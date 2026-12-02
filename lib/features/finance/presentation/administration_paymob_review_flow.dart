import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/features/finance/domain/finance_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'administration_finance_cubit.dart';

Future<void> openPaymobResolutionDialog(
  BuildContext context,
  PendingPaymobAdjustment item,
  bool approved,
) async {
  final l10n = AppLocalizations.of(context)!;
  final formKey = GlobalKey<FormState>();
  final debtController = TextEditingController(text: '0');
  final commissionController = TextEditingController(text: '0');
  final noteController = TextEditingController();
  final values = await showDialog<(double, double, String)?>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(
        approved
            ? l10n.adminFinanceApproveAdjustment
            : l10n.adminFinanceRejectAdjustment,
      ),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${item.studentName} • ${AppFormatters.currency(item.providerAmount, locale: Localizations.localeOf(context))}',
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: debtController,
                enabled: approved,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.adminFinanceStudentDebtAdjustment,
                ),
                validator: (value) => _validateAmount(
                  value,
                  l10n,
                  maximum: item.providerAmount,
                  requiredZero: !approved,
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: commissionController,
                enabled: approved,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.adminFinanceCommissionReversal,
                  helperText: l10n.adminFinanceCommissionServerValidation,
                ),
                validator: (value) => _validateAmount(
                  value,
                  l10n,
                  requiredZero: !approved,
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: noteController,
                maxLength: 300,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.adminFinanceDecisionNote,
                ),
                validator: (value) {
                  final note = (value ?? '').trim();
                  if (note.isEmpty || note.length > 300) {
                    return l10n.adminFinanceDecisionNoteRequired;
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(l10n.teamCancel),
        ),
        FilledButton(
          onPressed: () {
            if (!formKey.currentState!.validate()) return;
            Navigator.pop(
              dialogContext,
              (
                double.parse(debtController.text.trim()),
                double.parse(commissionController.text.trim()),
                noteController.text.trim(),
              ),
            );
          },
          child: Text(
            approved
                ? l10n.adminFinanceApproveAdjustment
                : l10n.adminFinanceRejectAdjustment,
          ),
        ),
      ],
    ),
  );
  debtController.dispose();
  commissionController.dispose();
  noteController.dispose();
  if (values == null || !context.mounted) return;

  final result = await context.read<AdministrationFinanceCubit>().resolveAdjustment(
    reviewId: item.id,
    approved: approved,
    studentDebtAdjustmentAmount: values.$1,
    commissionReversalAmount: values.$2,
    decisionNote: values.$3,
  );
  if (result != null && context.mounted) {
    showAppSnackBar(
      context,
      message: l10n.adminFinanceAdjustmentResolved,
      type: AppSnackBarType.success,
    );
  }
}

String? _validateAmount(
  String? value,
  AppLocalizations l10n, {
  double? maximum,
  required bool requiredZero,
}) {
  final text = (value ?? '').trim();
  final amount = double.tryParse(text);
  if (amount == null || amount < 0 || (maximum != null && amount > maximum)) {
    return l10n.adminFinanceAdjustmentAmountInvalid;
  }
  final decimals = text.contains('.') ? text.split('.').last.length : 0;
  if (decimals > 2 || (requiredZero && amount != 0)) {
    return l10n.adminFinanceAdjustmentAmountInvalid;
  }
  return null;
}
