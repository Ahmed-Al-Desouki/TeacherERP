import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_teacher_erp/core/config/app_config.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/features/student_payments/domain/student_payment_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'student_payment_actions.dart';
import 'student_payment_cubit.dart';
import 'student_payment_form_logic.dart';
import 'student_payment_widgets.dart';
import 'student_instapay_widgets.dart';
import 'student_paymob_flow.dart';

class StudentPaymentContent extends StatefulWidget {
  const StudentPaymentContent({
    super.key,
    required this.details,
    required this.working,
  });

  final StudentPaymentDetails details;
  final bool working;

  @override
  State<StudentPaymentContent> createState() => _StudentPaymentContentState();
}

class _StudentPaymentContentState extends State<StudentPaymentContent> {
  final _amountController = TextEditingController();
  final _picker = ImagePicker();
  String? _selectedType;
  String? _selectedMethod;
  String? _selectedPaymobIntegration;
  XFile? _receipt;
  bool _showAllPayments = false;

  @override
  void initState() {
    super.initState();
    final options = widget.details.options;
    final types = StudentPaymentFormLogic.availableTypes(options);
    final methods = StudentPaymentFormLogic.availableMethods(
      instaPay: widget.details.instaPay,
      paymobEnabled: AppConfig.paymobIntegrations.isNotEmpty,
    );
    _selectedType = types.isEmpty ? null : types.first;
    _selectedMethod = methods.isEmpty ? null : methods.first;
    final integrations = AppConfig.paymobIntegrations;
    _selectedPaymobIntegration = integrations.isEmpty
        ? null
        : integrations.first;
    if (_selectedType != null) {
      _amountController.text = StudentPaymentFormLogic.defaultAmount(
        options,
        _selectedType!,
      ).toStringAsFixed(2);
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final options = widget.details.options;
    final types = StudentPaymentFormLogic.availableTypes(options);
    final selectedType = types.contains(_selectedType) ? _selectedType : null;
    final hasValidInstaPay = StudentPaymentFormLogic.hasValidInstaPay(
      widget.details.instaPay,
    );
    final methods = StudentPaymentFormLogic.availableMethods(
      instaPay: widget.details.instaPay,
      paymobEnabled: AppConfig.paymobIntegrations.isNotEmpty,
    );
    final selectedMethod = methods.contains(_selectedMethod)
        ? _selectedMethod
        : methods.isEmpty
        ? null
        : methods.first;
    final canSubmit =
        StudentPaymentFormLogic.isValidAmount(_amountController.text) &&
        selectedType != null;
    final payments = [...options.recentPayments]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 28),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.school_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      options.groupName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              StudentOutstandingHero(amount: options.totalOutstanding),
              const SizedBox(height: 12),
              StudentAccountBalances(options: options),
            ],
          ),
        ),
        if (options.debts.isNotEmpty) ...[
          const SizedBox(height: 12),
          AppCard(
            padding: EdgeInsets.zero,
            child: ExpansionTile(
              title: Text(l10n.studentPaymentDebts),
              leading: const Icon(Icons.history_rounded),
              childrenPadding: const EdgeInsetsDirectional.fromSTEB(
                12,
                0,
                12,
                8,
              ),
              children: options.debts
                  .where((debt) => debt.outstandingAmount > 0)
                  .map((debt) => StudentDebtCard(debt: debt))
                  .toList(growable: false),
            ),
          ),
        ],
        const SizedBox(height: 12),
        StudentPaymentAmountCard(
          types: types,
          selectedType: selectedType,
          amountController: _amountController,
          onTypeSelected: _selectType,
          onAmountChanged: () => setState(() {}),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.studentPaymentMethods,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        if (methods.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final method in methods)
                StudentPaymentMethodChip(
                  method: method,
                  selected: selectedMethod == method,
                  onTap: () => setState(() => _selectedMethod = method),
                ),
            ],
          )
        else
          AppCard(child: Text(l10n.studentPaymentNoMethods)),
        if (!hasValidInstaPay) ...[
          const SizedBox(height: 8),
          StudentInstaPayAvailabilityNotice(
            hasSettings: widget.details.instaPay != null,
          ),
        ],
        const SizedBox(height: 10),
        if (selectedMethod == 'InstaPay') ...[
          StudentInstaPayPanel(details: widget.details.instaPay!),
          const SizedBox(height: 12),
          const StudentInstaPaySteps(),
          const SizedBox(height: 12),
          StudentReceiptPicker(
            receipt: _receipt,
            onPick: _chooseReceipt,
            enabled: !widget.working,
          ),
          const SizedBox(height: 10),
          AppButton(
            label: l10n.studentPaymentSubmitReceipt,
            icon: Icons.upload_file_outlined,
            isLoading: widget.working,
            onPressed: canSubmit && _receipt != null && !widget.working
                ? () => StudentPaymentActions.submitReceipt(
                    cubit: context.read<StudentPaymentCubit>(),
                    details: widget.details,
                    receipt: _receipt!,
                    type: selectedType,
                    amount: double.parse(_amountController.text.trim()),
                  )
                : null,
          ),
        ] else if (selectedMethod == 'Paymob') ...[
          StudentPaymobPanel(
            integrations: AppConfig.paymobIntegrations,
            selectedIntegration: _selectedPaymobIntegration,
            onIntegrationChanged: (integration) =>
                setState(() => _selectedPaymobIntegration = integration),
            canSubmit: canSubmit,
            working: widget.working,
            onPressed: () => StudentPaymobFlow.start(
              context: context,
              sessionId: options.sessionId,
              type: selectedType ?? '',
              amount: double.tryParse(_amountController.text.trim()) ?? 0,
              integration: _selectedPaymobIntegration ?? '',
              idempotencyKey: StudentPaymentActions.newIdempotencyKey(),
            ),
          ),
        ],
        const SizedBox(height: 20),
        StudentPaymentHistorySection(
          payments: payments,
          expanded: _showAllPayments,
          onToggle: () => setState(() => _showAllPayments = !_showAllPayments),
        ),
      ],
    );
  }

  void _selectType(String type) => setState(() {
    _selectedType = type;
    _amountController.text = StudentPaymentFormLogic.defaultAmount(
      widget.details.options,
      type,
    ).toStringAsFixed(2);
  });

  Future<void> _chooseReceipt() async {
    final source = await StudentPaymentActions.showReceiptSources(context);
    if (source == null || !mounted) return;
    final image = await StudentPaymentActions.pickReceipt(
      context: context,
      picker: _picker,
      source: source,
    );
    if (image == null || !mounted) return;
    setState(() => _receipt = image);
  }
}
