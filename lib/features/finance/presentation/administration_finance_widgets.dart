import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_approval_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/status_badge.dart';
import 'package:smart_teacher_erp/features/finance/domain/finance_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'teacher_finance_cards.dart';
import 'teacher_finance_widgets.dart';

class PaymobAdjustmentCard extends StatelessWidget {
  const PaymobAdjustmentCard({
    super.key,
    required this.item,
    required this.busy,
    required this.onApprove,
    required this.onReject,
  });

  final PendingPaymobAdjustment item;
  final bool busy;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final typeLabel = switch (item.paymentType) {
      FinancePaymentType.perSession => l10n.studentPaymentPerSession,
      FinancePaymentType.monthlySubscription => l10n.studentPaymentMonthly,
      FinancePaymentType.debtSettlement => l10n.studentPaymentDebtSettlement,
    };
    return AppApprovalCard(
      itemKey: ValueKey(item.id),
      title: item.studentName,
      subtitle: '${item.tenantName} • $typeLabel',
      timestamp: DateFormat.yMMMd(locale.toLanguageTag())
          .add_jm()
          .format(item.createdAt),
      statusLabel: item.type,
      statusTone: StatusBadgeTone.warning,
      mediaPreview: PaymobAdjustmentDetails(item: item),
      approveLabel: l10n.adminFinanceApproveAdjustment,
      rejectLabel: l10n.adminFinanceRejectAdjustment,
      isBusy: busy,
      onApprove: onApprove,
      onReject: onReject,
    );
  }
}

class PaymobAdjustmentDetails extends StatelessWidget {
  const PaymobAdjustmentDetails({super.key, required this.item});

  final PendingPaymobAdjustment item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final rows = <(String, String)>[
      (l10n.adminFinanceProviderEvent, item.providerEventId),
      (l10n.adminFinanceTransaction, item.transactionId),
      (
        l10n.adminFinanceProviderAmount,
        AppFormatters.currency(item.providerAmount, locale: locale),
      ),
      (
        l10n.adminFinancePreviouslyRefunded,
        AppFormatters.currency(item.previouslyRefundedAmount, locale: locale),
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    row.$1,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    row.$2,
                    textAlign: TextAlign.end,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class AdministrationCommissionSummaryCard extends StatelessWidget {
  const AdministrationCommissionSummaryCard({
    super.key,
    required this.item,
  });

  final TeacherPlatformCommissionSummary item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            item.teacherName ?? item.tenantName ?? item.tenantId,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          _SummaryAmount(
            label: l10n.financeCommissionsTotalAmount,
            value: item.totalAmount,
            locale: locale,
          ),
          _SummaryAmount(
            label: l10n.financeCommissionsSettledAmount,
            value: item.settledAmount,
            locale: locale,
            count: item.settledCount,
          ),
          _SummaryAmount(
            label: l10n.financeCommissionsOutstandingAmount,
            value: item.outstandingAmount,
            locale: locale,
            count: item.outstandingCount,
          ),
        ],
      ),
    );
  }
}

class _SummaryAmount extends StatelessWidget {
  const _SummaryAmount({
    required this.label,
    required this.value,
    required this.locale,
    this.count,
  });

  final String label;
  final double value;
  final Locale locale;
  final int? count;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: 7),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(
          AppFormatters.currency(value, locale: locale),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        if (count != null) ...[
          const SizedBox(width: 6),
          Text('($count)', style: Theme.of(context).textTheme.bodySmall),
        ],
      ],
    ),
  );
}

class AdministrationCommissionSettingsCard extends StatefulWidget {
  const AdministrationCommissionSettingsCard({
    super.key,
    required this.settings,
    required this.saving,
    required this.onSave,
  });

  final PlatformCommissionSettings settings;
  final bool saving;
  final ValueChanged<(double, double)> onSave;

  @override
  State<AdministrationCommissionSettingsCard> createState() =>
      _AdministrationCommissionSettingsCardState();
}

class _AdministrationCommissionSettingsCardState
    extends State<AdministrationCommissionSettingsCard> {
  late final TextEditingController _sessionController = TextEditingController(
    text: _format(widget.settings.perSessionAmount),
  );
  late final TextEditingController _subscriptionController =
      TextEditingController(text: _format(widget.settings.monthlySubscriptionAmount));
  final _formKey = GlobalKey<FormState>();

  @override
  void didUpdateWidget(covariant AdministrationCommissionSettingsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.settings.perSessionAmount != widget.settings.perSessionAmount) {
      _sessionController.text = _format(widget.settings.perSessionAmount);
    }
    if (oldWidget.settings.monthlySubscriptionAmount !=
        widget.settings.monthlySubscriptionAmount) {
      _subscriptionController.text =
          _format(widget.settings.monthlySubscriptionAmount);
    }
  }

  String _format(double value) =>
      value == value.roundToDouble() ? value.toStringAsFixed(0) : value.toString();

  String? _validateAmount(String? value) {
    final parsed = double.tryParse((value ?? '').trim());
    if (parsed == null || parsed < 0 || parsed > 100000) {
      return AppLocalizations.of(context)!.adminFinanceCommissionAmountInvalid;
    }
    final parts = value!.trim().split('.');
    final decimals = parts.length > 1 ? parts.last.length : 0;
    if (decimals > 2) {
      return AppLocalizations.of(context)!.adminFinanceCommissionAmountInvalid;
    }
    return null;
  }

  @override
  void dispose() {
    _sessionController.dispose();
    _subscriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.adminFinanceCommissionSettings, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextFormField(
              controller: _sessionController,
              enabled: !widget.saving,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: _validateAmount,
              decoration: InputDecoration(labelText: l10n.adminFinancePerSession),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _subscriptionController,
              enabled: !widget.saving,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: _validateAmount,
              decoration: InputDecoration(labelText: l10n.adminFinanceMonthlySubscription),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: widget.saving
                  ? null
                  : () {
                      if (!_formKey.currentState!.validate()) return;
                      widget.onSave((
                        double.parse(_sessionController.text.trim()),
                        double.parse(_subscriptionController.text.trim()),
                      ));
                    },
              icon: widget.saving
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(l10n.adminFinanceSaveSettings),
            ),
          ],
        ),
      ),
    );
  }
}

class AdministrationCommissionsTab extends StatelessWidget {
  const AdministrationCommissionsTab({
    super.key,
    required this.summaries,
    required this.commissions,
    required this.settings,
    required this.loadingMore,
    required this.savingSettings,
    required this.onLoadMore,
    required this.onSaveSettings,
  });

  final List<TeacherPlatformCommissionSummary> summaries;
  final FinancePage<TeacherPlatformCommission> commissions;
  final PlatformCommissionSettings settings;
  final bool loadingMore;
  final bool savingSettings;
  final VoidCallback onLoadMore;
  final ValueChanged<(double, double)> onSaveSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdministrationCommissionSettingsCard(
          settings: settings,
          saving: savingSettings,
          onSave: onSaveSettings,
        ),
        FinanceSectionTitle(title: l10n.adminFinanceTeacherSummaries),
        if (summaries.isEmpty)
          FinanceEmptyCard(message: l10n.financeCommissionsEmptyTitle)
        else
          for (final item in summaries)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 10),
              child: AdministrationCommissionSummaryCard(item: item),
            ),
        FinanceSectionTitle(title: l10n.teacherFinanceCommissionsTab),
        if (commissions.items.isEmpty)
          FinanceEmptyCard(message: l10n.financeCommissionsEmptyTitle)
        else ...[
          for (final item in commissions.items)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 10),
              child: FinanceCommissionCard(item: item),
            ),
          if (commissions.hasMore)
            FinanceLoadMoreButton(
              loading: loadingMore,
              onPressed: onLoadMore,
            ),
        ],
      ],
    );
  }
}

class AdministrationPaymobReviewsTab extends StatelessWidget {
  const AdministrationPaymobReviewsTab({
    super.key,
    required this.page,
    required this.busyId,
    required this.loadingMore,
    required this.onLoadMore,
    required this.onResolve,
  });

  final FinancePage<PendingPaymobAdjustment> page;
  final String? busyId;
  final bool loadingMore;
  final VoidCallback onLoadMore;
  final void Function(PendingPaymobAdjustment item, bool approved) onResolve;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (page.items.isEmpty)
          FinanceEmptyCard(message: l10n.adminFinanceNoPaymobReviews)
        else ...[
          for (final item in page.items) ...[
            PaymobAdjustmentCard(
              item: item,
              busy: busyId == item.id,
              onApprove: () => onResolve(item, true),
              onReject: () => onResolve(item, false),
            ),
            const SizedBox(height: 12),
          ],
          if (page.hasMore)
            FinanceLoadMoreButton(
              loading: loadingMore,
              onPressed: onLoadMore,
            ),
        ],
      ],
    );
  }
}
