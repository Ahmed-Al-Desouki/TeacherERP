enum FinancePaymentType { perSession, monthlySubscription, debtSettlement }

class PendingFinanceReceipt {
  const PendingFinanceReceipt({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.amount,
    required this.type,
    required this.createdAt,
    required this.sessionId,
    required this.receiptImageUrl,
    this.profileImageUrl,
  });

  final String id;
  final String studentId;
  final String studentName;
  final String? profileImageUrl;
  final double amount;
  final FinancePaymentType type;
  final DateTime createdAt;
  final String sessionId;
  final String receiptImageUrl;
}

class PendingFinanceReceiptPage {
  const PendingFinanceReceiptPage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  final List<PendingFinanceReceipt> items;
  final int page;
  final int pageSize;
  final int totalCount;
}

class TeacherInstaPaySettings {
  const TeacherInstaPaySettings({required this.link, required this.qrImageUrl});

  final String link;
  final String qrImageUrl;
}

class FinancePage<T> {
  const FinancePage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  final List<T> items;
  final int page;
  final int pageSize;
  final int totalCount;

  bool get hasMore => page * pageSize < totalCount;
}

class MonthlyCollectionTotals {
  const MonthlyCollectionTotals({
    required this.successfulCount,
    required this.successfulAmount,
    required this.pendingCount,
    required this.pendingAmount,
    required this.reviewCount,
    required this.reviewAmount,
    required this.failedCount,
    required this.failedAmount,
    required this.refundedCount,
    required this.refundedAmount,
    required this.outstandingDebtCount,
    required this.outstandingDebtAmount,
  });

  final int successfulCount;
  final double successfulAmount;
  final int pendingCount;
  final double pendingAmount;
  final int reviewCount;
  final double reviewAmount;
  final int failedCount;
  final double failedAmount;
  final int refundedCount;
  final double refundedAmount;
  final int outstandingDebtCount;
  final double outstandingDebtAmount;
}

class MonthlyPaymentMethodSummary {
  const MonthlyPaymentMethodSummary({
    required this.method,
    required this.type,
    required this.successfulCount,
    required this.successfulAmount,
    required this.pendingCount,
    required this.pendingAmount,
    required this.reviewCount,
    required this.reviewAmount,
    required this.failedCount,
    required this.failedAmount,
    required this.refundedCount,
    required this.refundedAmount,
  });

  final String method;
  final FinancePaymentType type;
  final int successfulCount;
  final double successfulAmount;
  final int pendingCount;
  final double pendingAmount;
  final int reviewCount;
  final double reviewAmount;
  final int failedCount;
  final double failedAmount;
  final int refundedCount;
  final double refundedAmount;
}

class MonthlyCollectionTransaction {
  const MonthlyCollectionTransaction({
    required this.transactionId,
    required this.tenantId,
    required this.tenantName,
    required this.teacherId,
    required this.teacherName,
    required this.studentId,
    required this.studentName,
    required this.type,
    required this.method,
    required this.status,
    required this.amount,
    required this.refundedAmount,
    required this.createdAt,
    required this.occurredAt,
    this.updatedAt,
    this.relatedSessionId,
    this.centerId,
  });

  final String transactionId;
  final String tenantId;
  final String tenantName;
  final String teacherId;
  final String teacherName;
  final String studentId;
  final String studentName;
  final FinancePaymentType type;
  final String method;
  final String status;
  final double amount;
  final double refundedAmount;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime occurredAt;
  final String? relatedSessionId;
  final String? centerId;
}

class MonthlyOutstandingDebt {
  const MonthlyOutstandingDebt({
    required this.tenantId,
    required this.tenantName,
    required this.teacherId,
    required this.teacherName,
    required this.studentId,
    required this.studentName,
    required this.sessionId,
    required this.groupName,
    required this.sessionStart,
    required this.amount,
    required this.paidAmount,
    required this.outstandingAmount,
    this.centerId,
  });

  final String tenantId;
  final String tenantName;
  final String teacherId;
  final String teacherName;
  final String studentId;
  final String studentName;
  final String sessionId;
  final String groupName;
  final DateTime sessionStart;
  final double amount;
  final double paidAmount;
  final double outstandingAmount;
  final String? centerId;
}

class MonthlyCollectionReport {
  const MonthlyCollectionReport({
    required this.year,
    required this.month,
    required this.totals,
    required this.byMethodAndType,
    required this.transactions,
    required this.outstandingDebts,
  });

  final int year;
  final int month;
  final MonthlyCollectionTotals totals;
  final List<MonthlyPaymentMethodSummary> byMethodAndType;
  final FinancePage<MonthlyCollectionTransaction> transactions;
  final FinancePage<MonthlyOutstandingDebt> outstandingDebts;
}

class TeacherPlatformCommission {
  const TeacherPlatformCommission({
    required this.id,
    required this.tenantId,
    required this.tenantName,
    required this.teacherId,
    required this.teacherName,
    required this.studentId,
    required this.studentName,
    required this.sourceTransactionId,
    required this.type,
    required this.amount,
    required this.createdAt,
    this.sessionId,
    this.settledAt,
    this.settlementReference,
    this.collectionRequestedAt,
  });

  final String id;
  final String tenantId;
  final String tenantName;
  final String teacherId;
  final String teacherName;
  final String studentId;
  final String studentName;
  final String sourceTransactionId;
  final String? sessionId;
  final String type;
  final double amount;
  final DateTime createdAt;
  final DateTime? settledAt;
  final String? settlementReference;
  final DateTime? collectionRequestedAt;
}

class TeacherPlatformCommissionSummary {
  const TeacherPlatformCommissionSummary({
    required this.tenantId,
    this.tenantName,
    this.teacherId,
    this.teacherName,
    required this.entryCount,
    required this.totalAmount,
    required this.settledCount,
    required this.settledAmount,
    required this.outstandingCount,
    required this.outstandingAmount,
  });

  final String tenantId;
  final String? tenantName;
  final String? teacherId;
  final String? teacherName;
  final int entryCount;
  final double totalAmount;
  final int settledCount;
  final double settledAmount;
  final int outstandingCount;
  final double outstandingAmount;
}

class PendingPaymobAdjustment {
  const PendingPaymobAdjustment({
    required this.id,
    required this.tenantId,
    required this.tenantName,
    required this.transactionId,
    required this.studentId,
    required this.studentName,
    required this.paymentType,
    required this.paymentAmount,
    required this.previouslyRefundedAmount,
    required this.providerEventId,
    required this.type,
    required this.providerAmount,
    required this.currency,
    required this.createdAt,
    this.sessionId,
  });

  final String id;
  final String tenantId;
  final String tenantName;
  final String transactionId;
  final String studentId;
  final String studentName;
  final FinancePaymentType paymentType;
  final double paymentAmount;
  final String? sessionId;
  final double previouslyRefundedAmount;
  final String providerEventId;
  final String type;
  final double providerAmount;
  final String currency;
  final DateTime createdAt;
}

class PaymobAdjustmentResolution {
  const PaymobAdjustmentResolution({
    required this.id,
    required this.status,
    required this.providerAmount,
    required this.studentDebtAdjustmentAmount,
    required this.commissionReversalAmount,
    required this.reviewedAt,
  });

  final String id;
  final String status;
  final double providerAmount;
  final double studentDebtAdjustmentAmount;
  final double commissionReversalAmount;
  final DateTime reviewedAt;
}

class PlatformCommissionSettings {
  const PlatformCommissionSettings({
    required this.perSessionAmount,
    required this.monthlySubscriptionAmount,
    this.updatedByUserId,
    this.updatedAt,
  });

  final double perSessionAmount;
  final double monthlySubscriptionAmount;
  final String? updatedByUserId;
  final DateTime? updatedAt;
}

class PlatformCommissionCollectionRequestResult {
  const PlatformCommissionCollectionRequestResult({
    required this.tenantId,
    required this.year,
    required this.month,
    required this.commissionCount,
    required this.amount,
    required this.requestedAt,
  });

  final String tenantId;
  final int year;
  final int month;
  final int commissionCount;
  final double amount;
  final DateTime requestedAt;
}

class PlatformCommissionSettlementResult {
  const PlatformCommissionSettlementResult({
    required this.tenantId,
    required this.year,
    required this.month,
    required this.commissionCount,
    required this.amount,
    required this.settledAt,
    required this.settlementReference,
  });

  final String tenantId;
  final int year;
  final int month;
  final int commissionCount;
  final double amount;
  final DateTime settledAt;
  final String settlementReference;
}
