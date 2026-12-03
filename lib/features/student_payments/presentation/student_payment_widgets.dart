import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/features/student_payments/domain/student_payment_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class StudentOutstandingHero extends StatelessWidget {
  const StudentOutstandingHero({super.key, required this.amount});
  final double amount;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final color = amount > 0 ? colors.errorContainer : colors.tertiaryContainer;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.studentPaymentOutstanding,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            AppFormatters.currency(
              amount,
              locale: Localizations.localeOf(context),
            ),
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class StudentAccountBalances extends StatelessWidget {
  const StudentAccountBalances({super.key, required this.options});
  final FinancialPaymentOptions options;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 24,
      runSpacing: 12,
      children: [
        _Balance(
          label: l10n.studentPaymentBalance,
          amount: options.accountBalance,
        ),
        _Balance(
          label: l10n.studentPaymentWallet,
          amount: options.walletCredit,
        ),
        if (options.hasMonthlySubscription)
          Text(
            '${l10n.studentPaymentSubscription}: ${options.subscriptionMonth}/${options.subscriptionYear}',
          ),
      ],
    );
  }
}

class _Balance extends StatelessWidget {
  const _Balance({required this.label, required this.amount});
  final String label;
  final double amount;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.bodySmall),
      Text(
        AppFormatters.currency(amount, locale: Localizations.localeOf(context)),
        style: Theme.of(context).textTheme.titleMedium,
      ),
    ],
  );
}

class StudentDebtCard extends StatelessWidget {
  const StudentDebtCard({super.key, required this.debt});
  final StudentDebt debt;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: AppCard(
      child: Row(
        children: [
          const Icon(Icons.history_rounded),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  debt.groupName,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  DateFormat.yMMMd(
                    Localizations.localeOf(context).toLanguageTag(),
                  ).format(debt.sessionStart),
                ),
              ],
            ),
          ),
          Text(
            AppFormatters.currency(
              debt.outstandingAmount,
              locale: Localizations.localeOf(context),
            ),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ],
      ),
    ),
  );
}

class StudentPaymentHistoryCard extends StatelessWidget {
  const StudentPaymentHistoryCard({super.key, required this.payment});
  final StudentPaymentTransaction payment;
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final typeLabel = switch (payment.type) {
      'PerSession' => strings.studentPaymentPerSession,
      'DebtSettlement' => strings.studentPaymentDebtSettlement,
      'MonthlySubscription' => strings.studentPaymentMonthly,
      _ => payment.type,
    };
    final (statusLabel, statusIcon, statusColor) = switch (payment.status) {
      'PendingApproval' || 'PaymobPending' => (
        strings.studentPaymentStatusPending,
        Icons.schedule_rounded,
        Theme.of(context).colorScheme.tertiary,
      ),
      'Successful' => (
        strings.studentPaymentStatusSuccessful,
        Icons.check_circle_outline_rounded,
        Theme.of(context).colorScheme.primary,
      ),
      'Failed' || 'Voided' || 'Refunded' => (
        strings.studentPaymentStatusFailed,
        Icons.error_outline_rounded,
        Theme.of(context).colorScheme.error,
      ),
      _ => (
        strings.studentPaymentStatusOther,
        Icons.info_outline_rounded,
        Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    };
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 8),
      child: AppCard(
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.receipt_long_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppFormatters.currency(
                      payment.amount,
                      locale: Localizations.localeOf(context),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$typeLabel · ${DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag()).format(payment.createdAt)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 5, 8, 5),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(statusIcon, size: 14, color: statusColor),
                  const SizedBox(width: 4),
                  Text(
                    statusLabel,
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: statusColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StudentPaymentMethodChip extends StatelessWidget {
  const StudentPaymentMethodChip({
    super.key,
    required this.method,
    required this.selected,
    required this.onTap,
  });

  final String method;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isInstaPay = method == 'InstaPay';
    return ChoiceChip(
      avatar: Icon(
        isInstaPay ? Icons.account_balance_wallet_outlined : Icons.credit_card,
        size: 18,
      ),
      label: Text(
        isInstaPay
            ? l10n.studentPaymentMethodInstaPay
            : l10n.studentPaymentMethodPaymob,
      ),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class StudentPaymentHistorySection extends StatelessWidget {
  const StudentPaymentHistorySection({
    super.key,
    required this.payments,
    required this.expanded,
    required this.onToggle,
  });

  final List<StudentPaymentTransaction> payments;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final visible = expanded ? payments : payments.take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.studentPaymentHistory,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            if (payments.isNotEmpty)
              Text(
                '${payments.length}',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (visible.isEmpty)
          AppCard(child: Text(l10n.studentPaymentHistoryEmpty))
        else ...[
          for (final payment in visible)
            StudentPaymentHistoryCard(payment: payment),
          if (payments.length > 3)
            TextButton.icon(
              onPressed: onToggle,
              icon: Icon(
                expanded
                    ? Icons.expand_less_rounded
                    : Icons.expand_more_rounded,
              ),
              label: Text(
                expanded
                    ? l10n.studentPaymentHistoryShowLess
                    : l10n.studentPaymentHistoryShowAll,
              ),
            ),
        ],
      ],
    );
  }
}

class StudentPaymobPanel extends StatelessWidget {
  const StudentPaymobPanel({
    super.key,
    required this.integrations,
    required this.selectedIntegration,
    required this.onIntegrationChanged,
    required this.canSubmit,
    required this.working,
    required this.onPressed,
  });

  final List<String> integrations;
  final String? selectedIntegration;
  final ValueChanged<String> onIntegrationChanged;
  final bool canSubmit;
  final bool working;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.studentPaymentPaymob,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (integrations.isEmpty) ...[
            const SizedBox(height: 6),
            Text(
              l10n.studentPaymentPaymobUnavailable,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          if (integrations.length > 1) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final integration in integrations)
                  ChoiceChip(
                    label: Text(_integrationLabel(l10n, integration)),
                    selected: selectedIntegration == integration,
                    onSelected: working
                        ? null
                        : (_) => onIntegrationChanged(integration),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          AppButton(
            label: l10n.studentPaymentPaymobCheckout,
            icon: Icons.lock_outline_rounded,
            isLoading: working,
            onPressed:
                integrations.isNotEmpty &&
                    selectedIntegration != null &&
                    canSubmit &&
                    !working
                ? onPressed
                : null,
          ),
        ],
      ),
    );
  }

  String _integrationLabel(AppLocalizations l10n, String integration) =>
      switch (integration) {
        'VpcOnlineNonShopify' => l10n.studentPaymentPaymobCard,
        'UigOnlineNewNonShopify' => l10n.studentPaymentPaymobOnline,
        'CashCashChannel' => l10n.studentPaymentPaymobCash,
        _ => integration,
      };
}

class StudentPaymentTypeChip extends StatelessWidget {
  const StudentPaymentTypeChip({
    super.key,
    required this.type,
    required this.selected,
    required this.onTap,
  });
  final String type;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final label = switch (type) {
      'DebtSettlement' => strings.studentPaymentDebtSettlement,
      'PerSession' => strings.studentPaymentPerSession,
      _ => strings.studentPaymentMonthly,
    };
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class StudentPaymentAmountCard extends StatelessWidget {
  const StudentPaymentAmountCard({
    super.key,
    required this.types,
    required this.selectedType,
    required this.amountController,
    required this.onTypeSelected,
    required this.onAmountChanged,
  });

  final List<String> types;
  final String? selectedType;
  final TextEditingController amountController;
  final ValueChanged<String> onTypeSelected;
  final VoidCallback onAmountChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.studentPaymentType,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (types.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(l10n.studentPaymentNoPayableOptions),
            )
          else ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final type in types)
                  StudentPaymentTypeChip(
                    type: type,
                    selected: selectedType == type,
                    onTap: () => onTypeSelected(type),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => onAmountChanged(),
              decoration: InputDecoration(
                labelText: l10n.studentPaymentAmount,
                prefixIcon: const Icon(Icons.payments_outlined),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class StudentReceiptPicker extends StatelessWidget {
  const StudentReceiptPicker({
    super.key,
    required this.receipt,
    required this.onPick,
    this.enabled = true,
  });
  final XFile? receipt;
  final VoidCallback onPick;
  final bool enabled;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.studentPaymentReceipt,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          if (receipt != null) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(receipt!.path),
                height: 180,
                fit: BoxFit.cover,
              ),
            ),
            Text(receipt!.name, maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
          const SizedBox(height: 8),
          AppButton(
            label: l10n.studentPaymentPickReceipt,
            icon: Icons.add_a_photo_outlined,
            variant: AppButtonVariant.secondary,
            onPressed: enabled ? onPick : null,
          ),
        ],
      ),
    );
  }
}
