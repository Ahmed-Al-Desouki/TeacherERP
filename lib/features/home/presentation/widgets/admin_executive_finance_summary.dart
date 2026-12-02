import 'package:flutter/material.dart';

import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_kpi_tile.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class AdminExecutiveFinanceSummary extends StatelessWidget {
  const AdminExecutiveFinanceSummary({
    super.key,
    required this.dashboard,
    required this.onOpenPaymobReviews,
  });

  final RoleDashboard dashboard;
  final VoidCallback onOpenPaymobReviews;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final metrics = dashboard.metrics;
    final items = <(String, double, IconData, Color)>[
      (
        l10n.financeSuccessfulPayments,
        dashboard.collectedAmount,
        Icons.payments_outlined,
        theme.colorScheme.primary,
      ),
      (
        l10n.financePendingAmount,
        dashboard.pendingPaymentAmount,
        Icons.hourglass_bottom_rounded,
        theme.colorScheme.secondary,
      ),
      (
        l10n.financeOutstandingDebtAmount,
        dashboard.outstandingDebtAmount,
        Icons.account_balance_wallet_outlined,
        theme.colorScheme.error,
      ),
      (
        l10n.financeCommissionsOutstandingAmount,
        dashboard.outstandingCommissionAmount,
        Icons.pending_actions_rounded,
        theme.colorScheme.tertiary,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.adminFinanceTitle, style: theme.textTheme.titleLarge),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final tileWidth = (constraints.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final item in items)
                  SizedBox(
                    width: tileWidth,
                    child: AppKpiTile(
                      label: item.$1,
                      value: item.$2,
                      icon: item.$3,
                      accent: item.$4,
                      formatter: (value) => AppFormatters.currency(
                        value,
                        locale: locale,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.financeCommissionsSettledAmount,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              Text(
                AppFormatters.currency(
                  metrics['settledPlatformCommissionAmount'] ?? 0,
                  locale: locale,
                ),
                style: theme.textTheme.titleSmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _PendingReviewCard(
          icon: Icons.receipt_long_outlined,
          title: l10n.adminDashboardPendingPaymentReviews,
          count: metrics['pendingPaymentReviews'] ?? 0,
          subtitle:
              '${metrics['pendingPaymentReviews']?.toStringAsFixed(0) ?? '0'} ${l10n.financeTransactionsCount}',
        ),
        const SizedBox(height: 10),
        _PendingReviewCard(
          icon: Icons.fact_check_outlined,
          title: l10n.adminDashboardPaymobReviews,
          count: metrics['pendingPaymobAdjustments'] ?? 0,
          subtitle: l10n.adminDashboardOpenPaymobReviews,
          onTap: onOpenPaymobReviews,
        ),
      ],
    );
  }
}

class _PendingReviewCard extends StatelessWidget {
  const _PendingReviewCard({
    required this.icon,
    required this.title,
    required this.count,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final double count;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final child = AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            count.toStringAsFixed(0),
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ],
      ),
    );
    return child;
  }
}
