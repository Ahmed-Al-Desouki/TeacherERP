import '../domain/finance_models.dart';
import '../domain/finance_repository.dart';
import 'finance_remote_data_source.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  const FinanceRepositoryImpl(this._remote);

  final FinanceRemoteDataSource _remote;

  @override
  Future<PendingFinanceReceiptPage> loadPendingReceipts({
    required int page,
    required int pageSize,
  }) => _remote.loadPendingReceipts(page: page, pageSize: pageSize);

  @override
  Future<void> decideReceipt({
    required String transactionId,
    required bool approve,
  }) => _remote.decideReceipt(transactionId: transactionId, approve: approve);

  @override
  Future<TeacherInstaPaySettings?> loadInstaPaySettings() =>
      _remote.loadInstaPaySettings();

  @override
  Future<TeacherInstaPaySettings> updateInstaPaySettings({
    required String link,
    String? qrImagePath,
    String? fileName,
  }) => _remote.updateInstaPaySettings(
    link: link,
    qrImagePath: qrImagePath,
    fileName: fileName,
  );

  @override
  Future<MonthlyCollectionReport> loadMonthlyCollections({
    required int year,
    required int month,
    required int page,
    required int pageSize,
    required int debtPage,
    required int debtPageSize,
    String? centerId,
  }) => _remote.loadMonthlyCollections(
    year: year,
    month: month,
    page: page,
    pageSize: pageSize,
    debtPage: debtPage,
    debtPageSize: debtPageSize,
    centerId: centerId,
  );

  @override
  Future<FinancePage<TeacherPlatformCommission>> loadTeacherCommissions({
    required int year,
    required int month,
    required bool unsettledOnly,
    required int page,
    required int pageSize,
    String? centerId,
  }) => _remote.loadTeacherCommissions(
    year: year,
    month: month,
    unsettledOnly: unsettledOnly,
    page: page,
    pageSize: pageSize,
    centerId: centerId,
  );

  @override
  Future<TeacherPlatformCommissionSummary> loadTeacherCommissionSummary({
    required int year,
    required int month,
    String? centerId,
  }) => _remote.loadTeacherCommissionSummary(
    year: year,
    month: month,
    centerId: centerId,
  );

  @override
  Future<MonthlyCollectionReport> loadAdministratorMonthlyCollections({
    required int year,
    required int month,
    required int page,
    required int pageSize,
    required int debtPage,
    required int debtPageSize,
    String? tenantId,
  }) => _remote.loadAdministratorMonthlyCollections(
    year: year,
    month: month,
    page: page,
    pageSize: pageSize,
    debtPage: debtPage,
    debtPageSize: debtPageSize,
    tenantId: tenantId,
  );

  @override
  Future<FinancePage<PendingPaymobAdjustment>> loadPendingPaymobAdjustments({
    required int page,
    required int pageSize,
  }) => _remote.loadPendingPaymobAdjustments(page: page, pageSize: pageSize);

  @override
  Future<PaymobAdjustmentResolution> resolvePaymobAdjustment({
    required String reviewId,
    required bool approved,
    required double studentDebtAdjustmentAmount,
    required double commissionReversalAmount,
    required String? decisionNote,
  }) => _remote.resolvePaymobAdjustment(
    reviewId: reviewId,
    approved: approved,
    studentDebtAdjustmentAmount: studentDebtAdjustmentAmount,
    commissionReversalAmount: commissionReversalAmount,
    decisionNote: decisionNote,
  );

  @override
  Future<PlatformCommissionSettings> loadPlatformCommissionSettings() =>
      _remote.loadPlatformCommissionSettings();

  @override
  Future<PlatformCommissionSettings> updatePlatformCommissionSettings({
    required double perSessionAmount,
    required double monthlySubscriptionAmount,
  }) => _remote.updatePlatformCommissionSettings(
    perSessionAmount: perSessionAmount,
    monthlySubscriptionAmount: monthlySubscriptionAmount,
  );

  @override
  Future<FinancePage<TeacherPlatformCommission>> loadAdministratorCommissions({
    required int year,
    required int month,
    required bool unsettledOnly,
    required int page,
    required int pageSize,
  }) => _remote.loadAdministratorCommissions(
    year: year,
    month: month,
    unsettledOnly: unsettledOnly,
    page: page,
    pageSize: pageSize,
  );

  @override
  Future<List<TeacherPlatformCommissionSummary>>
  loadAdministratorCommissionSummaries({
    required int year,
    required int month,
  }) => _remote.loadAdministratorCommissionSummaries(
    year: year,
    month: month,
  );

  @override
  Future<PlatformCommissionCollectionRequestResult>
  requestCommissionCollection({
    required String tenantId,
    required int year,
    required int month,
  }) => _remote.requestCommissionCollection(
    tenantId: tenantId,
    year: year,
    month: month,
  );

  @override
  Future<PlatformCommissionSettlementResult> settlePlatformCommissions({
    required String tenantId,
    required int year,
    required int month,
    required String settlementReference,
  }) => _remote.settlePlatformCommissions(
    tenantId: tenantId,
    year: year,
    month: month,
    settlementReference: settlementReference,
  );
}
