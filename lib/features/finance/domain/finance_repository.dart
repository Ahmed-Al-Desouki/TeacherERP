import 'finance_models.dart';

abstract interface class FinanceRepository {
  Future<PendingFinanceReceiptPage> loadPendingReceipts({
    required int page,
    required int pageSize,
  });

  Future<void> decideReceipt({required String transactionId, required bool approve});

  Future<TeacherInstaPaySettings?> loadInstaPaySettings();

  Future<TeacherInstaPaySettings> updateInstaPaySettings({
    required String link,
    String? qrImagePath,
    String? fileName,
  });

  Future<MonthlyCollectionReport> loadMonthlyCollections({
    required int year,
    required int month,
    required int page,
    required int pageSize,
    required int debtPage,
    required int debtPageSize,
    String? centerId,
  });

  Future<FinancePage<TeacherPlatformCommission>> loadTeacherCommissions({
    required int year,
    required int month,
    required bool unsettledOnly,
    required int page,
    required int pageSize,
    String? centerId,
  });

  Future<TeacherPlatformCommissionSummary> loadTeacherCommissionSummary({
    required int year,
    required int month,
    String? centerId,
  });

  Future<MonthlyCollectionReport> loadAdministratorMonthlyCollections({
    required int year,
    required int month,
    required int page,
    required int pageSize,
    required int debtPage,
    required int debtPageSize,
    String? tenantId,
  });

  Future<FinancePage<PendingPaymobAdjustment>> loadPendingPaymobAdjustments({
    required int page,
    required int pageSize,
  });

  Future<PaymobAdjustmentResolution> resolvePaymobAdjustment({
    required String reviewId,
    required bool approved,
    required double studentDebtAdjustmentAmount,
    required double commissionReversalAmount,
    required String? decisionNote,
  });

  Future<PlatformCommissionSettings> loadPlatformCommissionSettings();

  Future<PlatformCommissionSettings> updatePlatformCommissionSettings({
    required double perSessionAmount,
    required double monthlySubscriptionAmount,
  });

  Future<FinancePage<TeacherPlatformCommission>> loadAdministratorCommissions({
    required int year,
    required int month,
    required bool unsettledOnly,
    required int page,
    required int pageSize,
  });

  Future<List<TeacherPlatformCommissionSummary>>
  loadAdministratorCommissionSummaries({
    required int year,
    required int month,
  });

  Future<PlatformCommissionCollectionRequestResult> requestCommissionCollection({
    required String tenantId,
    required int year,
    required int month,
  });

  Future<PlatformCommissionSettlementResult> settlePlatformCommissions({
    required String tenantId,
    required int year,
    required int month,
    required String settlementReference,
  });
}
