import 'package:smart_teacher_erp/features/student_payments/domain/student_payment_models.dart';
import 'package:smart_teacher_erp/core/utils/instapay_link.dart';

class StudentPaymentFormLogic {
  const StudentPaymentFormLogic._();

  static bool isValidAmount(String raw) {
    final value = raw.trim();
    final amount = double.tryParse(value);
    return amount != null &&
        amount > 0 &&
        RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(value);
  }

  static List<String> availableTypes(FinancialPaymentOptions options) {
    final unpaid = options.debts
        .where((debt) => debt.outstandingAmount > 0)
        .toList(growable: false);
    final otherDebt = unpaid.any((debt) => debt.sessionId != options.sessionId);
    return [
      if (options.totalOutstanding > 0) 'DebtSettlement',
      if (!otherDebt &&
          (options.canPrepayPerSession ||
              unpaid.any((debt) => debt.sessionId == options.sessionId)))
        'PerSession',
      if (!otherDebt &&
          options.monthlyPrice != null &&
          !options.hasMonthlySubscription)
        'MonthlySubscription',
    ];
  }

  static double defaultAmount(FinancialPaymentOptions options, String type) =>
      switch (type) {
        'DebtSettlement' => options.totalOutstanding,
        'PerSession' =>
          options.canPrepayPerSession
              ? ((options.perSessionPrice ?? 0) - options.walletCredit)
                    .clamp(0, double.infinity)
                    .toDouble()
              : options.debts
                    .where((debt) => debt.sessionId == options.sessionId)
                    .fold<double>(
                      0,
                      (sum, debt) => sum + debt.outstandingAmount,
                    ),
        'MonthlySubscription' => options.monthlyPrice ?? 0,
        _ => 0,
      };

  static bool hasValidInstaPay(InstaPayDetails? details) =>
      details != null && isValidInstaPayPaymentLink(details.link);

  static List<String> availableMethods({
    required InstaPayDetails? instaPay,
    required bool paymobEnabled,
  }) => [
    if (hasValidInstaPay(instaPay)) 'InstaPay',
    if (paymobEnabled) 'Paymob',
  ];
}
