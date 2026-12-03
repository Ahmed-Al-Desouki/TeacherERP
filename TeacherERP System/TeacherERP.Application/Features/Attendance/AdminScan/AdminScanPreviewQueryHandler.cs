using MediatR;
using TeacherERP.Application.Attendance;
using TeacherERP.Application.Features.Attendance;
using TeacherERP.Application.Features.Enrollment;
using TeacherERP.Application.Features.Tenants;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Attendance.AdminScan;

public sealed class AdminScanPreviewQueryHandler
    : IRequestHandler<AdminScanPreviewQuery, Result<AdminScanPreviewDto>>
{
    private readonly ICurrentUserService _currentUser;
    private readonly ICurrentTenantAccessor _currentTenant;
    private readonly IAttendanceRepository _attendance;
    private readonly IEnrollmentRepository _enrollment;
    private readonly IUserRepository _users;
    private readonly IFinancialLedgerService _financialLedger;
    private readonly TimeProvider _timeProvider;

    public AdminScanPreviewQueryHandler(
        ICurrentUserService currentUser,
        ICurrentTenantAccessor currentTenant,
        IAttendanceRepository attendance,
        IEnrollmentRepository enrollment,
        IUserRepository users,
        IFinancialLedgerService financialLedger,
        TimeProvider timeProvider)
    {
        _currentUser = currentUser;
        _currentTenant = currentTenant;
        _attendance = attendance;
        _enrollment = enrollment;
        _users = users;
        _financialLedger = financialLedger;
        _timeProvider = timeProvider;
    }

    public async Task<Result<AdminScanPreviewDto>> Handle(
        AdminScanPreviewQuery request,
        CancellationToken cancellationToken)
    {
        if (_currentUser.UserId is null)
            return Result<AdminScanPreviewDto>.Failure(
                new Error("Auth.Unauthorized", "You must be logged in."));

        if (_currentTenant.Current is not { } tenant)
            return Result<AdminScanPreviewDto>.Failure(TenantErrors.Required);

        var studentId = await _attendance.GetStudentIdByQrAsync(
            request.StudentQrCode.Trim(), cancellationToken);
        if (studentId is null)
            return Result<AdminScanPreviewDto>.Failure(AttendanceErrors.StudentNotFound);

        var student = await _users.GetByIdAsync(studentId.Value, cancellationToken);
        if (student is null)
            return Result<AdminScanPreviewDto>.Failure(AttendanceErrors.StudentNotFound);

        var member = await _enrollment.GetMemberAsync(
            tenant.TenantId, studentId.Value, cancellationToken);
        if (member is { Role: not TenantRole.Student })
            return Result<AdminScanPreviewDto>.Failure(AttendanceErrors.StudentNotFound);

        var activeEnrollment = await _enrollment.GetActiveEnrollmentAsync(
            tenant.TenantId, studentId.Value, cancellationToken);
        var now = _timeProvider.GetUtcNow().UtcDateTime;
        var running = await _attendance.GetRunningSessionsAsync(
            tenant.TenantId, now, AttendancePolicy.EarlyCheckInMinutes, null,
            cancellationToken);
        var canCollectCash = tenant.Role == TenantRole.Owner || tenant.HasFinancialDelegation;
        var paymentCoverageBySession = new Dictionary<Guid, FinancialAttendanceCoverage>();
        foreach (var session in running)
        {
            var coverage = await _financialLedger.GetAttendanceCoverageAsync(
                tenant.TenantId, studentId.Value, session.SessionId, cancellationToken);
            if (coverage.IsFailure)
                return Result<AdminScanPreviewDto>.Failure(coverage.Error);
            paymentCoverageBySession[session.SessionId] = coverage.Value!;
        }

        var suggestedGroupId = request.GroupId;
        if (suggestedGroupId is null && activeEnrollment is not null &&
            running.Any(session => session.GroupId == activeEnrollment.GroupId))
        {
            suggestedGroupId = activeEnrollment.GroupId;
        }
        else if (suggestedGroupId is null && running.Count == 1)
        {
            suggestedGroupId = running[0].GroupId;
        }

        if (suggestedGroupId is not null &&
            !running.Any(session => session.GroupId == suggestedGroupId))
        {
            return Result<AdminScanPreviewDto>.Failure(AttendanceErrors.NoSessionNow);
        }

        var selectedSession = suggestedGroupId is null
            ? null
            : running.FirstOrDefault(session => session.GroupId == suggestedGroupId);
        var alreadyRecorded = selectedSession is not null &&
            await _attendance.GetRecordAsync(
                selectedSession.SessionId, studentId.Value, cancellationToken) is not null;

        var isOtherGroupSession = activeEnrollment is not null &&
            selectedSession is not null &&
            activeEnrollment.GroupId != selectedSession.GroupId;
        var hasCompensableSession = false;
        if (isOtherGroupSession)
        {
            hasCompensableSession = await _attendance.FindCompensableSessionAsync(
                tenant.TenantId, activeEnrollment!.GroupId, studentId.Value, now,
                AttendancePolicy.CompensationWindowDays, cancellationToken) is not null;
        }

        var selectedCoverage = selectedSession is null
            ? null
            : paymentCoverageBySession[selectedSession.SessionId];
        if (selectedCoverage is not null && hasCompensableSession)
        {
            selectedCoverage = selectedCoverage with
            {
                IsCovered = true,
                Status = AttendancePaymentCoverageStatus.Compensation,
                AmountDue = 0m,
                CanCollectPerSession = false,
                CanCollectMonthlySubscription = false
            };
        }

        var blockReason = member?.Status switch
        {
            MembershipStatus.Blacklisted => EnrollmentErrors.NotAllowed.Code,
            MembershipStatus.Suspended => AttendanceErrors.Suspended.Code,
            _ when running.Count == 0 => AttendanceErrors.NoSessionNow.Code,
            _ when suggestedGroupId is null => AttendanceErrors.ChooseGroup.Code,
            _ when alreadyRecorded => AttendanceErrors.AlreadyHasRecord.Code,
            _ when selectedCoverage?.HasPendingPayment == true => AttendanceErrors.PaymentPending.Code,
            _ when selectedCoverage?.Status == AttendancePaymentCoverageStatus.PartialPayment => AttendanceErrors.PaymentPartial.Code,
            _ when selectedCoverage?.IsCovered == false => AttendanceErrors.PaymentRequired.Code,
            _ => null
        };

        var currentGroup = activeEnrollment is null
            ? null
            : running.FirstOrDefault(x => x.GroupId == activeEnrollment.GroupId)?.GroupName;
        var hasPendingEnrollmentRequest = await _enrollment.HasPendingRequestAsync(
            tenant.TenantId, studentId.Value, cancellationToken);

        var dto = new AdminScanPreviewDto(
            student.Id,
            student.FullName,
            student.ProfileImageUrl,
            member?.Status.ToString(),
            member?.ConsecutiveAbsences,
            hasPendingEnrollmentRequest,
            activeEnrollment?.GroupId,
            currentGroup,
            suggestedGroupId,
            alreadyRecorded,
            isOtherGroupSession,
            hasCompensableSession,
            blockReason is null,
            blockReason,
            canCollectCash,
            running.Select(session =>
            {
                var coverage = selectedSession?.SessionId == session.SessionId && selectedCoverage is not null
                    ? selectedCoverage
                    : paymentCoverageBySession[session.SessionId];
                if (!canCollectCash)
                {
                    coverage = coverage with
                    {
                        AmountDue = 0m,
                        PerSessionPrice = null,
                        MonthlyPrice = null,
                        CanCollectPerSession = false,
                        CanCollectMonthlySubscription = false
                    };
                }

                return new AdminScanPreviewSessionDto(
                    session.SessionId, session.GroupId, session.GroupName, session.CenterName,
                    session.StartTime, session.EndTime, coverage);
            }).ToArray());

        return Result<AdminScanPreviewDto>.Success(dto);
    }
}
