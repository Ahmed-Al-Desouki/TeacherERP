import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/theme/app_gradients.dart';
import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_kpi_tile.dart';
import 'package:smart_teacher_erp/core/widgets/shimmer_loading.dart';
import 'package:smart_teacher_erp/features/finance/domain/finance_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'teacher_finance_cards.dart';

class FinancePeriodPicker extends StatelessWidget {
  const FinancePeriodPicker({
    super.key,
    required this.period,
    required this.enabled,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime period;
  final bool enabled;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final l10n = AppLocalizations.of(context)!;
    final previousIcon = Directionality.of(context) == ui.TextDirection.rtl
        ? Icons.chevron_right_rounded
        : Icons.chevron_left_rounded;
    final nextIcon = Directionality.of(context) == ui.TextDirection.rtl
        ? Icons.chevron_left_rounded
        : Icons.chevron_right_rounded;
    return AppCard(
      child: Row(
        children: [
          IconButton(
            tooltip: l10n.financePreviousMonth,
            onPressed: enabled ? onPrevious : null,
            icon: Icon(previousIcon),
          ),
          Expanded(
            child: Text(
              DateFormat.yMMMM(locale).format(period),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(
            tooltip: l10n.financeNextMonth,
            onPressed: enabled ? onNext : null,
            icon: Icon(nextIcon),
          ),
        ],
      ),
    );
  }
}

class FinanceHeroCard extends StatelessWidget {
  const FinanceHeroCard({
    super.key,
    required this.title,
    required this.amount,
    required this.caption,
  });

  final String title;
  final double amount;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: AppGradients.royalHero,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              AppFormatters.currency(amount, locale: Localizations.localeOf(context)),
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              caption,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onPrimary.withValues(alpha: 0.82),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FinanceMetric {
  const FinanceMetric({
    required this.label,
    required this.value,
    required this.icon,
    this.caption,
    this.accent,
  });

  final String label;
  final double value;
  final IconData icon;
  final String? caption;
  final Color? accent;
}

class FinanceMetricsGrid extends StatelessWidget {
  const FinanceMetricsGrid({super.key, required this.metrics});

  final List<FinanceMetric> metrics;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = (constraints.maxWidth - 12) / 2;
      return Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final metric in metrics)
            SizedBox(
              width: width,
              child: AppKpiTile(
                label: metric.label,
                value: metric.value,
                icon: metric.icon,
                caption: metric.caption,
                accent: metric.accent,
                formatter: (value) => AppFormatters.currency(
                  value,
                  locale: Localizations.localeOf(context),
                ),
              ),
            ),
        ],
      );
    },
  );
}

class TeacherCollectionsTab extends StatelessWidget {
  const TeacherCollectionsTab({
    super.key,
    required this.report,
    required this.loadingTransactions,
    required this.loadingDebts,
    required this.onLoadTransactions,
    required this.onLoadDebts,
  });

  final MonthlyCollectionReport report;
  final bool loadingTransactions;
  final bool loadingDebts;
  final VoidCallback onLoadTransactions;
  final VoidCallback onLoadDebts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final totals = report.totals;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FinanceHeroCard(
          title: l10n.financeSuccessfulPayments,
          amount: totals.successfulAmount,
          caption:
              '${l10n.financeTransactionsCount}: ${NumberFormat.decimalPattern(locale).format(totals.successfulCount)}',
        ),
        const SizedBox(height: 12),
        FinanceMetricsGrid(
          metrics: [
            FinanceMetric(
              label: l10n.financePendingAmount,
              value: totals.pendingAmount,
              caption: '${l10n.financeTransactionsCount}: ${totals.pendingCount}',
              icon: Icons.hourglass_bottom_rounded,
              accent: Theme.of(context).colorScheme.secondary,
            ),
            FinanceMetric(
              label: l10n.financeReviewAmount,
              value: totals.reviewAmount,
              caption: '${l10n.financeTransactionsCount}: ${totals.reviewCount}',
              icon: Icons.rate_review_outlined,
              accent: Theme.of(context).colorScheme.tertiary,
            ),
            FinanceMetric(
              label: l10n.financeOutstandingDebtAmount,
              value: totals.outstandingDebtAmount,
              caption:
                  '${l10n.financeTransactionsCount}: ${totals.outstandingDebtCount}',
              icon: Icons.account_balance_wallet_outlined,
              accent: Theme.of(context).colorScheme.error,
            ),
            FinanceMetric(
              label: l10n.financeFailedOrRefunded,
              value: totals.failedAmount + totals.refundedAmount,
              caption:
                  '${l10n.studentPaymentStatusFailed}: ${totals.failedCount} • ${l10n.financePaymentStatusRefunded}: ${totals.refundedCount}',
              icon: Icons.assignment_return_outlined,
              accent: Theme.of(context).colorScheme.error,
            ),
          ],
        ),
        FinanceSectionTitle(title: l10n.financePaymentMethods),
        if (report.byMethodAndType.isEmpty)
          FinanceEmptyCard(message: l10n.financeTransactionsEmpty)
        else
          for (final item in report.byMethodAndType)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 10),
              child: FinanceMethodSummaryCard(item: item),
            ),
        FinanceSectionTitle(title: l10n.financeTransactionsTitle),
        if (report.transactions.items.isEmpty)
          FinanceEmptyCard(message: l10n.financeTransactionsEmpty)
        else ...[
          for (final item in report.transactions.items)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 10),
              child: FinanceTransactionCard(item: item),
            ),
          if (report.transactions.hasMore)
            FinanceLoadMoreButton(
              loading: loadingTransactions,
              onPressed: onLoadTransactions,
            ),
        ],
        FinanceSectionTitle(title: l10n.financeDebtsTitle),
        if (report.outstandingDebts.items.isEmpty)
          FinanceEmptyCard(message: l10n.financeDebtsEmpty)
        else ...[
          for (final item in report.outstandingDebts.items)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 10),
              child: FinanceDebtCard(item: item),
            ),
          if (report.outstandingDebts.hasMore)
            FinanceLoadMoreButton(
              loading: loadingDebts,
              onPressed: onLoadDebts,
            ),
        ],
      ],
    );
  }
}

class TeacherCommissionsTab extends StatelessWidget {
  const TeacherCommissionsTab({
    super.key,
    required this.summary,
    required this.commissions,
    required this.loadingMore,
    required this.onLoadMore,
  });

  final TeacherPlatformCommissionSummary? summary;
  final FinancePage<TeacherPlatformCommission>? commissions;
  final bool loadingMore;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final totals = summary;
    if (totals == null) {
      return FinanceEmptyCard(message: l10n.financeCommissionsEmptyTitle);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FinanceHeroCard(
          title: l10n.financeCommissionsTotalAmount,
          amount: totals.totalAmount,
          caption:
              '${l10n.financeCommissionsOutstandingAmount}: ${AppFormatters.currency(totals.outstandingAmount, locale: Localizations.localeOf(context))}',
        ),
        const SizedBox(height: 12),
        FinanceMetricsGrid(
          metrics: [
            FinanceMetric(
              label: l10n.financeCommissionsSettledAmount,
              value: totals.settledAmount,
              caption: '${l10n.financeTransactionsCount}: ${totals.settledCount}',
              icon: Icons.check_circle_outline_rounded,
              accent: Theme.of(context).colorScheme.tertiary,
            ),
            FinanceMetric(
              label: l10n.financeCommissionsOutstandingAmount,
              value: totals.outstandingAmount,
              caption:
                  '${l10n.financeTransactionsCount}: ${totals.outstandingCount}',
              icon: Icons.pending_actions_rounded,
              accent: Theme.of(context).colorScheme.secondary,
            ),
          ],
        ),
        FinanceSectionTitle(title: l10n.teacherFinanceCommissionsTab),
        if (commissions == null || commissions!.items.isEmpty)
          FinanceEmptyCard(message: l10n.financeCommissionsEmptyTitle)
        else ...[
          for (final item in commissions!.items)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 10),
              child: FinanceCommissionCard(item: item),
            ),
          if (commissions!.hasMore)
            FinanceLoadMoreButton(
              loading: loadingMore,
              onPressed: onLoadMore,
            ),
        ],
      ],
    );
  }
}

class FinanceLoadMoreButton extends StatelessWidget {
  const FinanceLoadMoreButton({
    super.key,
    required this.loading,
    required this.onPressed,
  });

  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: loading
        ? const CircularProgressIndicator()
        : TextButton(
            onPressed: onPressed,
            child: Text(AppLocalizations.of(context)!.sessionContentLoadMore),
          ),
  );
}

class TeacherFinanceLoading extends StatelessWidget {
  const TeacherFinanceLoading({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
    children: const [
      AppCard(child: ShimmerLoading.rectangular(height: 72)),
      SizedBox(height: 12),
      AppCard(child: ShimmerLoading.rectangular(height: 220)),
      SizedBox(height: 12),
      AppCard(child: ShimmerLoading.rectangular(height: 120)),
    ],
  );
}
