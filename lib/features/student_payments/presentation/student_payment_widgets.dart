import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_copy_banner.dart';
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
    final statusLabel = switch (payment.status) {
      'PendingApproval' ||
      'PaymobPending' => strings.studentPaymentStatusPending,
      'Successful' => strings.studentPaymentStatusSuccessful,
      'Failed' || 'Voided' || 'Refunded' => strings.studentPaymentStatusFailed,
      _ => strings.studentPaymentStatusOther,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.receipt_long_outlined),
          title: Text(
            AppFormatters.currency(
              payment.amount,
              locale: Localizations.localeOf(context),
            ),
          ),
          subtitle: Text(
            '$typeLabel • ${DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag()).format(payment.createdAt)}',
          ),
          trailing: Text(statusLabel, textAlign: TextAlign.end),
        ),
      ),
    );
  }
}

class StudentInstaPayPanel extends StatelessWidget {
  const StudentInstaPayPanel({super.key, required this.details});
  final InstaPayDetails details;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        AppCopyBanner(
          title: l10n.studentPaymentInstaPayLink,
          value: details.link,
          copyLabel: l10n.linkCopy,
          copiedLabel: l10n.linkCopied,
        ),
        if (details.qrImageUrl.isNotEmpty) ...[
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              children: [
                Text(l10n.studentPaymentInstaPayQr),
                const SizedBox(height: 10),
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: 220,
                    maxWidth: 220,
                  ),
                  child: Image.network(
                    details.qrImageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.qr_code_2, size: 96),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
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

class StudentReceiptPicker extends StatelessWidget {
  const StudentReceiptPicker({
    super.key,
    required this.receipt,
    required this.onPick,
  });
  final XFile? receipt;
  final VoidCallback onPick;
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
            onPressed: onPick,
          ),
        ],
      ),
    );
  }
}
