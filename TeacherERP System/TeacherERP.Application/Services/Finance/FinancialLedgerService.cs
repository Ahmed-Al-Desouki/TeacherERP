using System.Data;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Finance
{
    public sealed class FinancialLedgerService : IFinancialLedgerService
    {
        private readonly IFinancialLedgerRepository _repository;
        private readonly IEnrollmentRepository _enrollmentRepository;
        private readonly IUnitOfWork _unitOfWork;
        private readonly IAuditRepository _auditRepository;
        private readonly ICurrentTenantAccessor? _currentTenant;
        private readonly TimeProvider _timeProvider;

        public FinancialLedgerService(IFinancialLedgerRepository repository, IEnrollmentRepository enrollmentRepository,
            IUnitOfWork unitOfWork, IAuditRepository auditRepository, ICurrentTenantAccessor? currentTenant = null,
            TimeProvider? timeProvider = null)
        {
            _repository = repository;
            _enrollmentRepository = enrollmentRepository;
            _unitOfWork = unitOfWork;
            _auditRepository = auditRepository;
            _currentTenant = currentTenant;
            _timeProvider = timeProvider ?? TimeProvider.System;
        }

        public async Task<Result<FinancialPaymentOptions>> GetOptionsAsync(Guid tenantId, Guid studentId, Guid sessionId, CancellationToken cancellationToken)
        {
            var info = await _repository.GetSessionInfoAsync(tenantId, studentId, sessionId, cancellationToken);
            if (info is null)
                return Result<FinancialPaymentOptions>.Failure(FinanceErrors.StudentOrSessionNotFound);
            var hasPresentAttendance = await _repository.HasPresentAttendanceAsync(
                tenantId, studentId, sessionId, cancellationToken);
            var enrollment = hasPresentAttendance
                ? null
                : await _enrollmentRepository.GetActiveEnrollmentAsync(tenantId, studentId, cancellationToken);
            var canPrepayForSession = !hasPresentAttendance
                && info.SessionEndUtc is { } sessionEnd
                && sessionEnd > _timeProvider.GetUtcNow().UtcDateTime
                && enrollment is { Status: EnrollmentStatus.Active }
                && enrollment.GroupId == info.GroupId;
            if (!hasPresentAttendance && !canPrepayForSession)
                return Result<FinancialPaymentOptions>.Failure(FinanceErrors.StudentOrSessionNotFound);
            var debts = await _repository.GetOutstandingObligationsAsync(tenantId, studentId, cancellationToken);
            var (year, month) = GetCalendarMonth(info);
            var hasSubscription = await _repository.HasMonthlySubscriptionAsync(tenantId, studentId, info.GroupId, year, month, cancellationToken);
            var items = debts.Select(x => new FinancialDebtItem(x.SessionId, x.GroupId, x.GroupName, x.SessionStartUtc,
                x.Amount, x.PaidAmount, x.OutstandingAmount)).ToList();
            var member = await _enrollmentRepository.GetMemberAsync(info.TenantId, studentId, cancellationToken);
            var recent = await _repository.GetRecentPaymentsAsync(tenantId, studentId, cancellationToken);
            var currentObligation = await _repository.GetObligationAsync(
                tenantId, studentId, sessionId, cancellationToken);
            var sessionPaymentAlreadyRecorded = await _repository.HasRecordedPerSessionPaymentAsync(
                tenantId, studentId, sessionId, cancellationToken);
            var currentBalance = _currentTenant?.Current?.Role == TenantRole.Assistant
                ? 0m : member?.CurrentBalance ?? 0m;
            return Result<FinancialPaymentOptions>.Success(new FinancialPaymentOptions(
                studentId, info.GroupId, info.SessionId, info.GroupName, info.PerSessionPrice, info.MonthlyPrice,
                items, items.Sum(x => x.OutstandingAmount), currentBalance,
                Math.Max(0m, currentBalance),
                recent.Select(x => new FinancialTransactionItem(x.Id, x.Amount, x.Type, x.Status, x.CreatedAt, x.RelatedSessionId)).ToList(),
                hasSubscription, year, month,
                CanPrepayPerSession: canPrepayForSession
                    && member is { Status: MembershipStatus.Active }
                    && currentObligation is null && !hasSubscription
                    && info.PerSessionPrice is > 0
                    && Math.Max(0m, currentBalance) < info.PerSessionPrice.Value
                    && !sessionPaymentAlreadyRecorded));
        }

        public async Task<Result<FinancialAttendanceCoverage>> GetAttendanceCoverageAsync(
            Guid tenantId, Guid studentId, Guid sessionId, CancellationToken cancellationToken)
        {
            var info = await _repository.GetSessionInfoForAttendanceAsync(
                tenantId, studentId, sessionId, cancellationToken);
            if (info is null || info.TenantId != tenantId)
                return Result<FinancialAttendanceCoverage>.Failure(FinanceErrors.StudentOrSessionNotFound);

            var currentObligation = await _repository.GetObligationAsync(
                tenantId, studentId, sessionId, cancellationToken);
            var price = info.PerSessionPrice;
            if (price is not > 0)
            {
                return Result<FinancialAttendanceCoverage>.Success(new FinancialAttendanceCoverage(
                    true, AttendancePaymentCoverageStatus.Free, 0m, price, info.MonthlyPrice,
                    false, false, false));
            }

            var period = GetCalendarMonth(info);
            var hasSubscription = await _repository.HasMonthlySubscriptionAsync(
                tenantId, studentId, info.GroupId, period.Year, period.Month, cancellationToken);
            if (hasSubscription)
            {
                return Result<FinancialAttendanceCoverage>.Success(new FinancialAttendanceCoverage(
                    true, AttendancePaymentCoverageStatus.MonthlySubscription, 0m, price,
                    info.MonthlyPrice, false, false, false));
            }

            if (currentObligation?.IsSettled == true)
            {
                return Result<FinancialAttendanceCoverage>.Success(new FinancialAttendanceCoverage(
                    true, AttendancePaymentCoverageStatus.SessionPayment, 0m, price,
                    info.MonthlyPrice, false, false, false));
            }

            var successfulPrepaymentTotal = await _repository.GetSuccessfulPerSessionPaymentTotalAsync(
                tenantId, studentId, sessionId, cancellationToken);
            var member = await _enrollmentRepository.GetMemberAsync(tenantId, studentId, cancellationToken);
            var debts = await _repository.GetOutstandingObligationsAsync(tenantId, studentId, cancellationToken);
            var previousDebt = debts.Where(x => x.SessionId != sessionId)
                .Sum(x => x.OutstandingAmount);
            var availableCredit = Math.Max(0m, member?.CurrentBalance ?? 0m);
            var creditAfterPreviousDebt = Math.Max(0m, availableCredit - previousDebt);
            var obligationDue = currentObligation?.OutstandingAmount ?? price.Value;

            if (currentObligation is null && successfulPrepaymentTotal > 0)
            {
                obligationDue = Math.Max(0m, price.Value - Math.Min(price.Value, successfulPrepaymentTotal));
            }

            var hasPendingPayment = await _repository.HasOpenExternalPaymentAsync(
                    tenantId, studentId, PaymentType.PerSession, sessionId, cancellationToken)
                || await _repository.HasOpenExternalPaymentAsync(
                    tenantId, studentId, PaymentType.MonthlySubscription, sessionId, cancellationToken);

            var isCoveredByPayment = successfulPrepaymentTotal >= price.Value
                && currentObligation is null && obligationDue == 0m;
            var isCoveredByWallet = currentObligation is null
                && obligationDue > 0m && creditAfterPreviousDebt >= obligationDue;
            var isCovered = obligationDue <= 0m || isCoveredByWallet;
            if (isCovered)
            {
                return Result<FinancialAttendanceCoverage>.Success(new FinancialAttendanceCoverage(
                    true,
                    isCoveredByPayment
                        ? AttendancePaymentCoverageStatus.SessionPayment
                        : AttendancePaymentCoverageStatus.WalletCredit,
                    0m,
                    price,
                    info.MonthlyPrice,
                    hasPendingPayment,
                    false,
                    false));
            }

            var amountDue = currentObligation is null
                ? Math.Max(0m, obligationDue - creditAfterPreviousDebt)
                : obligationDue;
            var hasPartialSuccessfulPayment = currentObligation is null
                && successfulPrepaymentTotal > 0 && successfulPrepaymentTotal < price.Value;
            var canCollectPerSession = !hasPendingPayment
                && (currentObligation is not null || successfulPrepaymentTotal < price.Value);
            var canCollectMonthlySubscription = !hasPendingPayment
                && info.MonthlyPrice is > 0 && previousDebt <= availableCredit;

            return Result<FinancialAttendanceCoverage>.Success(new FinancialAttendanceCoverage(
                false,
                hasPendingPayment
                    ? AttendancePaymentCoverageStatus.PendingPayment
                    : hasPartialSuccessfulPayment
                        ? AttendancePaymentCoverageStatus.PartialPayment
                        : AttendancePaymentCoverageStatus.Unpaid,
                amountDue,
                price,
                info.MonthlyPrice,
                hasPendingPayment,
                canCollectPerSession,
                canCollectMonthlySubscription));
        }

        public async Task RecordPresentAttendanceAsync(Guid tenantId, Guid studentId, Guid sessionId,
            Guid? compensatesSessionId, CancellationToken cancellationToken)
        {
            // التعويض لا يفرض رسماً ثانياً، والحضور المكرر لا ينشئ استحقاقاً مكرراً.
            if (compensatesSessionId.HasValue) return;
            var info = await _repository.GetSessionInfoAsync(tenantId, studentId, sessionId, cancellationToken);
            if (info is null || info.TenantId != tenantId || info.PerSessionPrice is not > 0) return;
            if (await _repository.GetObligationAsync(tenantId, studentId, sessionId, cancellationToken) is not null) return;
            var period = GetCalendarMonth(info);
            if (await _repository.HasMonthlySubscriptionAsync(tenantId, studentId, info.GroupId,
                    period.Year, period.Month, cancellationToken)) return;

            var member = await _enrollmentRepository.GetMemberAsync(tenantId, studentId, cancellationToken);
            var price = info.PerSessionPrice.Value;
            var obligation = FinancialObligation.Create(tenantId, studentId, info.GroupId, sessionId,
                info.GroupName, info.SessionStartUtc, price);
            var prepayment = await _repository.GetSuccessfulPerSessionPaymentAsync(
                tenantId, studentId, sessionId, cancellationToken);
            var prepaymentAmount = await _repository.GetSuccessfulPerSessionPaymentTotalAsync(
                tenantId, studentId, sessionId, cancellationToken);
            if (prepaymentAmount > 0)
            {
                var sessionPayment = Math.Min(price, prepaymentAmount);
                if (sessionPayment > 0) obligation.ApplyPayment(sessionPayment);
            }
            if (member is not null)
            {
                var credit = Math.Max(0m, member.CurrentBalance);
                var existingDebts = await _repository.GetOutstandingObligationsAsync(tenantId, studentId, cancellationToken);
                foreach (var debt in existingDebts)
                {
                    if (credit <= 0) break;
                    credit -= debt.ApplyPayment(credit);
                }
                var usedOnPreviousDebt = Math.Max(0m, member.CurrentBalance) - credit;
                if (usedOnPreviousDebt > 0) member.DeductBalance(usedOnPreviousDebt);
                var appliedCredit = Math.Min(credit, obligation.OutstandingAmount);
                if (appliedCredit > 0) obligation.ApplyPayment(appliedCredit);
                if (appliedCredit > 0) member.DeductBalance(appliedCredit);
                if (obligation.OutstandingAmount > 0)
                    member.DeductBalance(obligation.OutstandingAmount);
            }
            _repository.AddObligation(obligation);

            if (obligation.IsSettled)
            {
                if (prepayment is not null
                    && !await _repository.HasSessionCommissionAsync(
                        tenantId, studentId, sessionId, cancellationToken))
                {
                    var settings = await _repository.GetPlatformCommissionSettingsAsync(cancellationToken)
                        ?? PlatformCommissionSettings.CreateDefault();
                    if (settings.PerSessionAmount > 0)
                    {
                        _repository.AddPlatformCommission(PlatformCommission.ForSession(
                            tenantId, studentId, info.GroupId, prepayment.Id, sessionId,
                            settings.PerSessionAmount));
                    }
                }
            }
        }

        public Task<Result<CashPaymentResult>> CollectCashAsync(Guid tenantId, Guid processorId,
            CashPaymentRequest request, CancellationToken cancellationToken)
        {
            return _unitOfWork.ExecuteInTransactionAsync(async () =>
            {
                if (!string.IsNullOrWhiteSpace(request.IdempotencyKey))
                {
                    if (request.IdempotencyKey.Length is < 8 or > 128)
                        return Result<CashPaymentResult>.Failure(FinanceErrors.InvalidIdempotencyKey);

                    var fingerprint = CreateCashRequestFingerprint(request);
                    var previous = await _repository.GetPaymentByIdempotencyAsync(
                        tenantId, request.StudentId, request.IdempotencyKey, cancellationToken);
                    if (previous is not null)
                    {
                        if (previous.Provider != request.Method || previous.RequestFingerprint != fingerprint)
                            return Result<CashPaymentResult>.Failure(FinanceErrors.IdempotencyKeyReused);

                        var debts = await _repository.GetOutstandingObligationsAsync(
                            tenantId, request.StudentId, cancellationToken);
                        return Result<CashPaymentResult>.Success(new CashPaymentResult(
                            previous.Id, previous.Type, previous.Amount,
                            debts.Sum(x => x.OutstandingAmount),
                            previous.Type == PaymentType.MonthlySubscription));
                    }
                }

                var result = await CollectCashCoreAsync(tenantId, processorId, request, cancellationToken);
                if (result.IsFailure) return result;

                var payment = result.Value!;
                var auditAction = request.Method == PaymentProvider.Other
                    ? AuditAction.OtherPaymentRecorded : AuditAction.CashPaymentCollected;
                _auditRepository.Add(AuditLog.Create(tenantId, processorId, auditAction,
                    request.StudentId,
                    $"{request.Method} payment transaction {payment.TransactionId}; type={request.PaymentType}; amount={request.Amount}."));
                await _unitOfWork.SaveChangesAsync(cancellationToken);
                return result;
            },
                IsolationLevel.Serializable, cancellationToken);
        }

        private static string CreateCashRequestFingerprint(CashPaymentRequest request)
        {
            var value = string.Join("|", request.SessionId.ToString("N"), request.PaymentType,
                request.Amount.ToString("0.00", CultureInfo.InvariantCulture), request.Method);
            return Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(value)));
        }

        private async Task<Result<CashPaymentResult>> CollectCashCoreAsync(Guid tenantId, Guid processorId,
            CashPaymentRequest request, CancellationToken cancellationToken, Transaction? externalPayment = null)
        {
            if (request.Amount < 0 || (request.Amount == 0 && request.PaymentType != PaymentType.MonthlySubscription)
                || decimal.Round(request.Amount, 2) != request.Amount)
                return Result<CashPaymentResult>.Failure(FinanceErrors.InvalidAmount);
            if (externalPayment is null && request.Method is not (PaymentProvider.Cash or PaymentProvider.Other))
                return Result<CashPaymentResult>.Failure(FinanceErrors.UnsupportedPaymentType);

            var member = await _enrollmentRepository.GetMemberAsync(
                tenantId, request.StudentId, cancellationToken);
            var info = member is null
                ? await _repository.GetSessionInfoForAttendanceAsync(
                    tenantId, request.StudentId, request.SessionId, cancellationToken)
                : await _repository.GetSessionInfoAsync(
                    tenantId, request.StudentId, request.SessionId, cancellationToken);
            if (info is null || info.TenantId != tenantId)
                return Result<CashPaymentResult>.Failure(FinanceErrors.StudentOrSessionNotFound);
            var hasPresentAttendance = await _repository.HasPresentAttendanceAsync(
                tenantId, request.StudentId, request.SessionId, cancellationToken);
            var activeEnrollment = hasPresentAttendance || externalPayment is not null
                ? null
                : await _enrollmentRepository.GetActiveEnrollmentAsync(
                    tenantId, request.StudentId, cancellationToken);
            var canPrepayForSession = info.SessionEndUtc is { } sessionEnd
                && sessionEnd > _timeProvider.GetUtcNow().UtcDateTime
                && (activeEnrollment is null
                    || activeEnrollment is { Status: EnrollmentStatus.Active }
                        && activeEnrollment.GroupId == info.GroupId);
            if (!hasPresentAttendance && !canPrepayForSession && externalPayment is null)
                return Result<CashPaymentResult>.Failure(FinanceErrors.StudentOrSessionNotFound);

            if (member is { Role: not TenantRole.Student })
                return Result<CashPaymentResult>.Failure(FinanceErrors.StudentOrSessionNotFound);
            var assistantScope = _currentTenant?.Current?.Role == TenantRole.Assistant;
            var availableMemberBalance = assistantScope ? 0m : member?.CurrentBalance ?? 0m;

            var debts = await _repository.GetOutstandingObligationsAsync(tenantId, request.StudentId, cancellationToken);
            var currentDebt = await _repository.GetObligationAsync(tenantId, request.StudentId, request.SessionId, cancellationToken);
            var previousDebts = debts.Where(x => x.SessionId != request.SessionId).ToList();
            var transactionId = Guid.NewGuid();
            var remainingDebt = debts.Sum(x => x.OutstandingAmount);
            var paymentType = request.PaymentType;
            var cashAmount = request.Amount;
            if (member is null && paymentType == PaymentType.DebtSettlement)
                return Result<CashPaymentResult>.Failure(FinanceErrors.StudentOrSessionNotFound);
            var commissionableSessions = new List<Guid>();
            var paymentAllocations = new List<(Guid ObligationId, Guid GroupId, decimal Amount)>();
            var commissionSettings = await _repository.GetPlatformCommissionSettingsAsync(cancellationToken)
                ?? PlatformCommissionSettings.CreateDefault();
            var currentPeriod = GetCalendarMonth(info);
            var hasMonthlySubscription = await _repository.HasMonthlySubscriptionAsync(
                tenantId, request.StudentId, info.GroupId, currentPeriod.Year, currentPeriod.Month,
                cancellationToken);
            var canCreditUnattendedSessionPayment = currentDebt is null
                && request.PaymentType == PaymentType.PerSession
                && info.PerSessionPrice is > 0
                && (!hasMonthlySubscription || externalPayment is not null)
                && (canPrepayForSession || externalPayment is not null);
            var successfulPrepaymentTotal = currentDebt is null && request.PaymentType == PaymentType.PerSession
                ? await _repository.GetSuccessfulPerSessionPaymentTotalAsync(
                    tenantId, request.StudentId, request.SessionId, cancellationToken)
                : 0m;
            if (canCreditUnattendedSessionPayment && externalPayment is null
                && await _repository.HasRecordedPerSessionPaymentAsync(
                    tenantId, request.StudentId, request.SessionId, cancellationToken))
            {
                if (successfulPrepaymentTotal >= info.PerSessionPrice!.Value)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.SessionChargeNotFound);
                if (successfulPrepaymentTotal == 0m)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.PaymentAlreadyPending);
            }

            // Validate every branch before mutating tracked balances or debts. This is especially
            // important when this method participates in a larger webhook transaction that also
            // persists an immutable provider event.
            var previousOutstanding = previousDebts.Sum(x => x.OutstandingAmount);
            var walletAfterPreviousDebts = Math.Max(0m, availableMemberBalance) - previousOutstanding;
            walletAfterPreviousDebts = Math.Max(0m, walletAfterPreviousDebts);
            if (paymentType == PaymentType.DebtSettlement)
            {
                if (!debts.Any(x => x.OutstandingAmount > 0))
                    return Result<CashPaymentResult>.Failure(FinanceErrors.NoOutstandingDebt);
            }
            else if (paymentType == PaymentType.PerSession)
            {
                if ((currentDebt is null && !canCreditUnattendedSessionPayment)
                    || currentDebt?.IsSettled == true)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.SessionChargeNotFound);
            }
            else if (paymentType == PaymentType.MonthlySubscription)
            {
                if (walletAfterPreviousDebts == 0m && previousOutstanding > Math.Max(0m, availableMemberBalance))
                    return Result<CashPaymentResult>.Failure(FinanceErrors.PreviousDebtMustBeSettled);
                if (info.MonthlyPrice is not { } configuredMonthlyPrice)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.MonthlyPriceNotConfigured);
                if (request.Amount + walletAfterPreviousDebts < configuredMonthlyPrice)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.InsufficientPayment);
                if (hasMonthlySubscription)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.SubscriptionAlreadyExists);
            }
            else
            {
                return Result<CashPaymentResult>.Failure(FinanceErrors.UnsupportedPaymentType);
            }

            // المحفظة تُستخدم أولاً لتغطية أقدم المديونيات قبل تحصيل رسوم جديدة.
            var availableCredit = Math.Max(0m, availableMemberBalance);
            var initialCredit = availableCredit;
            foreach (var debt in previousDebts)
            {
                if (availableCredit <= 0) break;
                availableCredit -= debt.ApplyPayment(availableCredit);
            }
            var walletUsedForPreviousDebt = initialCredit - availableCredit;
            if (walletUsedForPreviousDebt > 0) member?.DeductBalance(walletUsedForPreviousDebt);

            if (paymentType == PaymentType.DebtSettlement)
            {
                var unpaidSessionIds = debts.Where(x => x.OutstandingAmount > 0).Select(x => x.SessionId).ToHashSet();
                paymentAllocations = ApplyCashToDebts(debts, request.Amount);
                commissionableSessions.AddRange(debts.Where(x => x.IsSettled && unpaidSessionIds.Contains(x.SessionId))
                    .Select(x => x.SessionId));
                member?.AddBalance(request.Amount);
            }
            else if (paymentType == PaymentType.PerSession)
            {
                if (currentDebt is not null)
                {
                    var applied = currentDebt.ApplyPayment(request.Amount);
                    if (currentDebt.IsSettled) commissionableSessions.Add(currentDebt.SessionId);
                    // CurrentBalance mirrors the account's net debt/credit; paying an
                    // existing obligation must first clear its negative balance too.
                    if (request.Amount > 0 && member is not null)
                        member.AddBalance(request.Amount);
                }
                else if (canCreditUnattendedSessionPayment && request.Amount > info.PerSessionPrice!.Value)
                {
                    if (member is null)
                        return Result<CashPaymentResult>.Failure(FinanceErrors.InvalidAmount);
                    member.AddBalance(request.Amount - info.PerSessionPrice.Value);
                }
            }
            else if (paymentType == PaymentType.MonthlySubscription)
            {
                var monthlyPrice = info.MonthlyPrice!.Value;
                var walletCredit = availableCredit;
                var walletContribution = Math.Min(walletCredit, monthlyPrice);
                var period = GetCalendarMonth(info);

                // قيمة الباقة تُسجّل في الاشتراك؛ الزيادة النقدية وحدها تصبح رصيداً للمستقبل.
                if (walletContribution > 0) member?.DeductBalance(walletContribution);
                if (request.Amount + walletContribution > monthlyPrice && member is not null)
                    member.AddBalance(request.Amount + walletContribution - monthlyPrice);
                if (currentDebt is not null)
                {
                    if (currentDebt.OutstandingAmount > 0) currentDebt.ApplyPayment(currentDebt.OutstandingAmount);
                    // إلغاء استحقاق حصة اليوم لأن الاشتراك الشهري يشملها.
                    member?.AddBalance(info.PerSessionPrice ?? 0m);
                }
                var payment = externalPayment ?? Transaction.CreatePayment(tenantId, request.StudentId, processorId,
                    request.Amount, PaymentType.MonthlySubscription, request.SessionId,
                    paymentMethod: request.Method, idempotencyKey: request.IdempotencyKey,
                    requestFingerprint: externalPayment is null ? CreateCashRequestFingerprint(request) : null);
                if (externalPayment is null)
                    _repository.AddPayment(payment);
                else
                    CompleteExternalPayment(payment, processorId);
                transactionId = payment.Id;
                _repository.AddSubscription(MonthlySubscription.Create(tenantId, request.StudentId, info.GroupId,
                    period.Year, period.Month, monthlyPrice, payment.Id));
                if (commissionSettings.MonthlySubscriptionAmount > 0)
                    _repository.AddPlatformCommission(PlatformCommission.ForMonthlySubscription(
                        tenantId, request.StudentId, info.GroupId, payment.Id, period.Year, period.Month,
                        commissionSettings.MonthlySubscriptionAmount));
                remainingDebt = previousDebts.Sum(x => x.OutstandingAmount);
                await _unitOfWork.SaveChangesAsync(cancellationToken);
                return Result<CashPaymentResult>.Success(new CashPaymentResult(transactionId,
                    PaymentType.MonthlySubscription, monthlyPrice, remainingDebt, true));
            }
            else
            {
                return Result<CashPaymentResult>.Failure(FinanceErrors.UnsupportedPaymentType);
            }

            if (externalPayment is null)
            {
                var successfulPayment = Transaction.CreatePayment(tenantId, request.StudentId, processorId,
                    cashAmount, paymentType, paymentType == PaymentType.PerSession ? request.SessionId : null,
                    paymentMethod: request.Method, idempotencyKey: request.IdempotencyKey,
                    requestFingerprint: request.IdempotencyKey is null
                        ? null : CreateCashRequestFingerprint(request));
                transactionId = successfulPayment.Id;
                _repository.AddPayment(successfulPayment);
            }
            else
            {
                CompleteExternalPayment(externalPayment, processorId);
                transactionId = externalPayment.Id;
            }
            foreach (var allocation in paymentAllocations)
            {
                _repository.AddPaymentAllocation(FinancialPaymentAllocation.Create(
                    tenantId, transactionId, allocation.ObligationId, allocation.GroupId, allocation.Amount));
            }
            foreach (var sessionId in commissionableSessions.Distinct())
            {
                if (commissionSettings.PerSessionAmount > 0
                    && !await _repository.HasSessionCommissionAsync(tenantId, request.StudentId, sessionId, cancellationToken))
                    _repository.AddPlatformCommission(PlatformCommission.ForSession(
                        tenantId, request.StudentId, debts.First(x => x.SessionId == sessionId).GroupId,
                        transactionId, sessionId, commissionSettings.PerSessionAmount));
            }
            await _unitOfWork.SaveChangesAsync(cancellationToken);

            var outstanding = await _repository.GetOutstandingObligationsAsync(tenantId, request.StudentId, cancellationToken);
            remainingDebt = outstanding.Sum(x => x.OutstandingAmount);
            return Result<CashPaymentResult>.Success(new CashPaymentResult(transactionId, paymentType,
                cashAmount, remainingDebt, false));
        }

        public Task<Result<CashPaymentResult>> ApproveExternalPaymentAsync(
            Guid tenantId, Guid reviewerId, Guid transactionId, CancellationToken cancellationToken)
        {
            return _unitOfWork.ExecuteInTransactionAsync(async () =>
            {
                var payment = await _repository.GetTransactionTrackedAsync(tenantId, transactionId, cancellationToken);
                if (payment is null || payment.ReceiptImageUrl is null)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.ExternalPaymentNotFound);
                if (payment.Status != TransactionStatus.PendingApproval)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.ExternalPaymentNotPending);
                if (payment.PaymentContextSessionId is not { } sessionId)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.ExternalPaymentNotPending);

                var result = await CollectCashCoreAsync(tenantId, reviewerId,
                    new CashPaymentRequest(payment.StudentId, sessionId, payment.Type, payment.Amount),
                    cancellationToken, payment);
                if (result.IsFailure) return result;

                _auditRepository.Add(AuditLog.Create(tenantId, reviewerId, AuditAction.InstaPayPaymentApproved,
                    payment.StudentId, $"InstaPay transaction {payment.Id} approved: {payment.Amount} {payment.Type}."));
                await _unitOfWork.SaveChangesAsync(cancellationToken);
                return result;
            }, IsolationLevel.Serializable, cancellationToken);
        }

        public Task<Result<bool>> RejectExternalPaymentAsync(
            Guid tenantId, Guid reviewerId, Guid transactionId, CancellationToken cancellationToken)
        {
            return _unitOfWork.ExecuteInTransactionAsync(async () =>
            {
                var payment = await _repository.GetTransactionTrackedAsync(tenantId, transactionId, cancellationToken);
                if (payment is null || payment.ReceiptImageUrl is null)
                    return Result<bool>.Failure(FinanceErrors.ExternalPaymentNotFound);
                if (payment.Status != TransactionStatus.PendingApproval)
                    return Result<bool>.Failure(FinanceErrors.ExternalPaymentNotPending);

                payment.RejectExternalPayment(reviewerId);
                _auditRepository.Add(AuditLog.Create(tenantId, reviewerId, AuditAction.InstaPayPaymentRejected,
                    payment.StudentId, $"InstaPay transaction {payment.Id} rejected: {payment.Amount} {payment.Type}."));
                await _unitOfWork.SaveChangesAsync(cancellationToken);
                return Result<bool>.Success(true);
            }, IsolationLevel.Serializable, cancellationToken);
        }

        public Task<Result<CashPaymentResult>> ApplyPaymobPaymentAsync(
            Guid tenantId, Guid transactionId, CancellationToken cancellationToken)
        {
            return _unitOfWork.ExecuteInTransactionAsync(async () =>
            {
                var payment = await _repository.GetTransactionTrackedAsync(tenantId, transactionId, cancellationToken);
                if (payment is null || payment.Provider != PaymentProvider.Paymob
                    || payment.Status != TransactionStatus.PaymobPending
                    || payment.PaymentContextSessionId is not { } sessionId)
                    return Result<CashPaymentResult>.Failure(FinanceErrors.PaymobPaymentNotPending);

                var result = await CollectCashCoreAsync(tenantId, Guid.Empty,
                    new CashPaymentRequest(payment.StudentId, sessionId, payment.Type, payment.Amount),
                    cancellationToken, payment);
                if (result.IsFailure) return result;

                _auditRepository.Add(AuditLog.Create(tenantId, null, AuditAction.PaymobPaymentSucceeded,
                    payment.StudentId, $"Paymob payment transaction {payment.Id} succeeded."));
                await _unitOfWork.SaveChangesAsync(cancellationToken);
                return result;
            }, IsolationLevel.Serializable, cancellationToken);
        }

        public async Task<Result<bool>> ApplyPaymobRefundDebtAsync(Guid tenantId, Guid transactionId,
            decimal amount, CancellationToken cancellationToken)
        {
            if (amount == 0) return Result<bool>.Success(true);
            if (amount < 0 || decimal.Round(amount, 2) != amount)
                return Result<bool>.Failure(FinanceErrors.InvalidAmount);

            var payment = await _repository.GetTransactionTrackedAsync(tenantId, transactionId, cancellationToken);
            if (payment is null || payment.Provider != PaymentProvider.Paymob
                || payment.Status != TransactionStatus.PaymobAdjustmentReview
                || payment.PaymentContextSessionId is not { } sessionId)
                return Result<bool>.Failure(FinanceErrors.PaymobAdjustmentNotReviewable);

            var info = await _repository.GetSessionInfoAsync(tenantId, payment.StudentId, sessionId, cancellationToken);
            if (info is null || info.TenantId != tenantId)
                return Result<bool>.Failure(FinanceErrors.StudentOrSessionNotFound);

            var member = await _enrollmentRepository.GetMemberAsync(tenantId, payment.StudentId, cancellationToken);
            if (member is null)
                return Result<bool>.Failure(FinanceErrors.StudentOrSessionNotFound);

            var obligation = await _repository.GetObligationAsync(tenantId, payment.StudentId, sessionId,
                cancellationToken);
            if (obligation is null)
                _repository.AddObligation(FinancialObligation.Create(tenantId, payment.StudentId,
                    info.GroupId, sessionId, info.GroupName, info.SessionStartUtc, amount));
            else
                obligation.AddRefundDebt(amount);

            // Reverse the collected amount in the member's net balance when the refund is
            // approved. The reopened obligation and the negative balance must stay in sync;
            // otherwise a later payment clears the debt but leaves duplicate wallet credit.
            member.DeductBalance(amount);

            return Result<bool>.Success(true);
        }

        private static void CompleteExternalPayment(Transaction payment, Guid processorId)
        {
            if (payment.Provider == PaymentProvider.Paymob)
                payment.MarkPaymobSucceeded();
            else
                payment.ApproveExternalPayment(processorId);
        }

        private static List<(Guid ObligationId, Guid GroupId, decimal Amount)> ApplyCashToDebts(
            IEnumerable<FinancialObligation> debts, decimal amount)
        {
            var remaining = amount;
            var allocations = new List<(Guid ObligationId, Guid GroupId, decimal Amount)>();
            foreach (var debt in debts)
            {
                if (remaining <= 0) break;
                var applied = debt.ApplyPayment(remaining);
                remaining -= applied;
                if (applied > 0)
                    allocations.Add((debt.Id, debt.GroupId, applied));
            }

            return allocations;
        }

        private static (int Year, int Month) GetCalendarMonth(FinancialSessionInfo info)
        {
            DateTime localStart;
            try
            {
                var zone = TimeZoneInfo.FindSystemTimeZoneById(info.TenantTimeZoneId);
                localStart = TimeZoneInfo.ConvertTimeFromUtc(DateTime.SpecifyKind(info.SessionStartUtc, DateTimeKind.Utc), zone);
            }
            catch (TimeZoneNotFoundException)
            {
                localStart = info.SessionStartUtc;
            }
            catch (InvalidTimeZoneException)
            {
                localStart = info.SessionStartUtc;
            }
            return (localStart.Year, localStart.Month);
        }
    }

    public static class FinanceErrors
    {
        public static readonly Error StudentOrSessionNotFound = new("Finance.StudentOrSessionNotFound", "The student or session was not found.");
        public static readonly Error InvalidAmount = new("Finance.InvalidAmount", "The amount must be a positive value with at most two decimal places.");
        public static readonly Error PreviousDebtMustBeSettled = new("Finance.PreviousDebtMustBeSettled", "Settle the student's previous debt before collecting a new session fee.");
        public static readonly Error SessionChargeNotFound = new("Finance.SessionChargeNotFound", "No unpaid charge exists for this session.");
        public static readonly Error NoOutstandingDebt = new("Finance.NoOutstandingDebt", "The student has no outstanding debt to settle.");
        public static readonly Error MonthlyPriceNotConfigured = new("Finance.MonthlyPriceNotConfigured", "A monthly price is not configured for this group.");
        public static readonly Error InsufficientPayment = new("Finance.InsufficientPayment", "The payment is less than the monthly subscription price.");
        public static readonly Error SubscriptionAlreadyExists = new("Finance.SubscriptionAlreadyExists", "The student already has a subscription for this group and calendar month.");
        public static readonly Error InvalidIdempotencyKey = new("Finance.InvalidIdempotencyKey", "The cash payment idempotency key must contain between 8 and 128 characters.");
        public static readonly Error IdempotencyKeyReused = new("Finance.IdempotencyKeyReused", "The idempotency key was already used with different payment details.");
        public static readonly Error UnsupportedPaymentType = new("Finance.UnsupportedPaymentType", "This payment type is not supported by the cash payment endpoint.");
        public static readonly Error PaymentSettingsRequired = new("Finance.PaymentSettingsRequired", "The teacher has not configured InstaPay yet.");
        public static readonly Error InvalidPaymentLink = new("Finance.InvalidPaymentLink", "A valid HTTPS InstaPay link is required.");
        public static readonly Error PaymentReceiptRequired = new("Finance.PaymentReceiptRequired", "A receipt image is required.");
        public static readonly Error PaymentReceiptInvalid = new("Finance.PaymentReceiptInvalid", "A payment receipt image is required.");
        public static readonly Error PaymentImageInvalid = new("Finance.PaymentImageInvalid", "The payment image must be a valid JPEG, PNG, or WebP image under 10 MB.");
        public static readonly Error PaymentQrRequired = new("Finance.PaymentQrRequired", "A QR image is required when setting up InstaPay for the first time.");
        public static readonly Error PaymentAlreadyPending = new("Finance.PaymentAlreadyPending", "A payment receipt is already waiting for review for this session and payment type.");
        public static readonly Error ExternalPaymentNotFound = new("Finance.ExternalPaymentNotFound", "The payment request was not found.");
        public static readonly Error ExternalPaymentNotPending = new("Finance.ExternalPaymentNotPending", "The payment request is no longer pending.");
        public static readonly Error StudentOnly = new("Finance.StudentOnly", "This operation is available to the student only.");
        public static readonly Error PaymobPaymentNotPending = new("Finance.PaymobPaymentNotPending", "The Paymob payment is not pending.");
        public static readonly Error PaymobAdjustmentNotReviewable = new("Finance.PaymobAdjustmentNotReviewable", "The Paymob adjustment is not eligible for financial reconciliation.");
    }
}
