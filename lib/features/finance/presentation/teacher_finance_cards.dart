import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_avatar.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/status_badge.dart';
import 'package:smart_teacher_erp/features/finance/domain/finance_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class FinanceSectionTitle extends StatelessWidget {
  const FinanceSectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: 18, bottom: 8),
    child: Text(title, style: Theme.of(context).textTheme.titleMedium),
  );
}

class FinanceEmptyCard extends StatelessWidget {
  const FinanceEmptyCard({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Row(
      children: [
        Icon(
          Icons.inbox_outlined,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(message)),
      ],
    ),
  );
}

class FinanceMethodSummaryCard extends StatelessWidget {
  const FinanceMethodSummaryCard({super.key, required this.item});

  final MonthlyPaymentMethodSummary item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${_methodLabel(l10n, item.method)} • ${_typeLabel(l10n, item.type)}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 12),
          _FinanceAmountLine(
            label: l10n.studentPaymentStatusSuccessful,
            count: item.successfulCount,
            amount: item.successfulAmount,
            locale: locale,
          ),
          _FinanceAmountLine(
            label: l10n.studentPaymentStatusPending,
            count: item.pendingCount,
            amount: item.pendingAmount,
            locale: locale,
          ),
          _FinanceAmountLine(
            label: l10n.financeReviewAmount,
            count: item.reviewCount,
            amount: item.reviewAmount,
            locale: locale,
          ),
          _FinanceAmountLine(
            label: l10n.studentPaymentStatusFailed,
            count: item.failedCount,
            amount: item.failedAmount,
            locale: locale,
          ),
          _FinanceAmountLine(
            label: l10n.financePaymentStatusRefunded,
            count: item.refundedCount,
            amount: item.refundedAmount,
            locale: locale,
          ),
        ],
      ),
    );
  }

  String _methodLabel(AppLocalizations l10n, String method) =>
      switch (method.toLowerCase()) {
        'cash' => l10n.financePaymentMethodCash,
        'instapay' => l10n.financePaymentMethodInstaPay,
        'paymob' => l10n.financePaymentMethodPaymob,
        'other' => l10n.financePaymentMethodOther,
        _ => method,
      };

  String _typeLabel(AppLocalizations l10n, FinancePaymentType type) => switch (type) {
    FinancePaymentType.perSession => l10n.studentPaymentPerSession,
    FinancePaymentType.monthlySubscription => l10n.studentPaymentMonthly,
    FinancePaymentType.debtSettlement => l10n.studentPaymentDebtSettlement,
  };
}

class _FinanceAmountLine extends StatelessWidget {
  const _FinanceAmountLine({
    required this.label,
    required this.count,
    required this.amount,
    required this.locale,
  });

  final String label;
  final int count;
  final double amount;
  final Locale locale;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: 5),
    child: Row(
      children: [
        Expanded(child: Text('$label · $count')),
        Text(AppFormatters.currency(amount, locale: locale)),
      ],
    ),
  );
}

class FinanceTransactionCard extends StatelessWidget {
  const FinanceTransactionCard({super.key, required this.item});

  final MonthlyCollectionTransaction item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppAvatar(
                semanticLabel: item.studentName,
                displayName: item.studentName,
                size: 44,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.studentName,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${_methodLabel(l10n, item.method)} • ${_typeLabel(l10n, item.type)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              StatusBadge(
                label: _statusLabel(l10n, item.status),
                tone: _statusTone(item.status),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            AppFormatters.currency(item.amount, locale: locale),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            DateFormat.yMMMd(locale.toLanguageTag())
                .add_jm()
                .format(item.occurredAt),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  String _methodLabel(AppLocalizations l10n, String method) =>
      switch (method.toLowerCase()) {
        'cash' => l10n.financePaymentMethodCash,
        'instapay' => l10n.financePaymentMethodInstaPay,
        'paymob' => l10n.financePaymentMethodPaymob,
        'other' => l10n.financePaymentMethodOther,
        _ => method,
      };

  String _typeLabel(AppLocalizations l10n, FinancePaymentType type) => switch (type) {
    FinancePaymentType.perSession => l10n.studentPaymentPerSession,
    FinancePaymentType.monthlySubscription => l10n.studentPaymentMonthly,
    FinancePaymentType.debtSettlement => l10n.studentPaymentDebtSettlement,
  };

  String _statusLabel(AppLocalizations l10n, String status) =>
      switch (status.toLowerCase()) {
        'successful' || 'succeeded' || 'completed' =>
          l10n.studentPaymentStatusSuccessful,
        'pending' || 'paymobadjustmentreview' || 'review' =>
          l10n.studentPaymentStatusPending,
        'failed' => l10n.studentPaymentStatusFailed,
        'refunded' => l10n.financePaymentStatusRefunded,
        _ => status,
      };

  StatusBadgeTone _statusTone(String status) => switch (status.toLowerCase()) {
    'successful' || 'succeeded' || 'completed' => StatusBadgeTone.success,
    'pending' || 'paymobadjustmentreview' || 'review' =>
      StatusBadgeTone.warning,
    'failed' => StatusBadgeTone.error,
    'refunded' => StatusBadgeTone.info,
    _ => StatusBadgeTone.neutral,
  };
}

class FinanceDebtCard extends StatelessWidget {
  const FinanceDebtCard({super.key, required this.item});

  final MonthlyOutstandingDebt item;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Row(
        children: [
          AppAvatar(
            semanticLabel: item.studentName,
            displayName: item.studentName,
            size: 44,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.studentName, style: Theme.of(context).textTheme.titleSmall),
                Text(
                  '${item.groupName} • ${DateFormat.yMMMd(locale.toLanguageTag()).format(item.sessionStart)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${l10n.financeOutstandingDebtAmount}: ${AppFormatters.currency(item.outstandingAmount, locale: locale)}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FinanceCommissionCard extends StatelessWidget {
  const FinanceCommissionCard({super.key, required this.item});

  final TeacherPlatformCommission item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final settled = item.settledAt != null;
    final type = switch (item.type.toLowerCase()) {
      'persession' => l10n.studentPaymentPerSession,
      'monthlysubscription' => l10n.studentPaymentMonthly,
      _ => item.type,
    };
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppAvatar(
                semanticLabel: item.studentName,
                displayName: item.studentName,
                size: 44,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.studentName, style: Theme.of(context).textTheme.titleSmall),
                    Text(
                      type,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              StatusBadge(
                label: settled
                    ? l10n.financeCommissionStatusSettled
                    : l10n.financeCommissionStatusPending,
                tone: settled ? StatusBadgeTone.success : StatusBadgeTone.warning,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            AppFormatters.currency(item.amount, locale: locale),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (item.settlementReference != null) ...[
            const SizedBox(height: 4),
            Text(item.settlementReference!),
          ],
        ],
      ),
    );
  }
}
