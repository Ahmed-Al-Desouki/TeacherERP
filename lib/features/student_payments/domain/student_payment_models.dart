class StudentPaymentDetails {
  const StudentPaymentDetails({required this.options, required this.instaPay});
  final FinancialPaymentOptions options;
  final InstaPayDetails? instaPay;
}

class FinancialPaymentOptions {
  const FinancialPaymentOptions({
    required this.studentId,
    required this.groupId,
    required this.sessionId,
    required this.groupName,
    required this.perSessionPrice,
    required this.monthlyPrice,
    required this.debts,
    required this.totalOutstanding,
    required this.accountBalance,
    required this.walletCredit,
    required this.recentPayments,
    required this.hasMonthlySubscription,
    required this.subscriptionYear,
    required this.subscriptionMonth,
    required this.canPrepayPerSession,
  });

  final String studentId;
  final String groupId;
  final String sessionId;
  final String groupName;
  final double? perSessionPrice;
  final double? monthlyPrice;
  final List<StudentDebt> debts;
  final double totalOutstanding;
  final double accountBalance;
  final double walletCredit;
  final List<StudentPaymentTransaction> recentPayments;
  final bool hasMonthlySubscription;
  final int subscriptionYear;
  final int subscriptionMonth;
  final bool canPrepayPerSession;
}

class StudentDebt {
  const StudentDebt({
    required this.sessionId,
    required this.groupName,
    required this.sessionStart,
    required this.originalAmount,
    required this.paidAmount,
    required this.outstandingAmount,
  });
  final String sessionId;
  final String groupName;
  final DateTime sessionStart;
  final double originalAmount;
  final double paidAmount;
  final double outstandingAmount;
}

class StudentPaymentTransaction {
  const StudentPaymentTransaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.status,
    required this.createdAt,
  });
  final String id;
  final double amount;
  final String type;
  final String status;
  final DateTime createdAt;
}

class InstaPayDetails {
  const InstaPayDetails({required this.link, required this.qrImageUrl});
  final String link;
  final String qrImageUrl;
}

class PaymobIntentResult {
  const PaymobIntentResult({
    required this.transactionId,
    required this.status,
    required this.amount,
    required this.currency,
    required this.isProcessing,
    this.clientSecret,
    this.publicKey,
    this.errorCode,
  });
  final String transactionId;
  final String status;
  final double amount;
  final String currency;
  final bool isProcessing;
  final String? clientSecret;
  final String? publicKey;
  final String? errorCode;
}
