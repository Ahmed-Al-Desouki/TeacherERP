import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_teacher_erp/core/config/app_config.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/student_payments/domain/student_payment_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'student_payment_cubit.dart';
import 'student_payment_widgets.dart';

class StudentPaymentScreen extends StatelessWidget {
  const StudentPaymentScreen({super.key, required this.sessionId});
  final String sessionId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<StudentPaymentCubit>()..loadOptions(sessionId),
    child: _StudentPaymentBody(sessionId: sessionId),
  );
}

class _StudentPaymentBody extends StatelessWidget {
  const _StudentPaymentBody({required this.sessionId});
  final String sessionId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(l10n.studentPaymentsTitle),
      ),
      body: BlocConsumer<StudentPaymentCubit, StudentPaymentState>(
        listenWhen: (previous, current) =>
            previous.receiptTransactionId != current.receiptTransactionId ||
            previous.error != current.error,
        listener: (context, state) {
          if (state.receiptTransactionId != null) {
            showAppSnackBar(
              context,
              message: l10n.studentPaymentSubmitted,
              type: AppSnackBarType.success,
            );
            context.read<StudentPaymentCubit>().loadOptions(sessionId);
          } else if (state.error) {
            showAppSnackBar(
              context,
              message: l10n.authGenericError,
              type: AppSnackBarType.error,
            );
          }
        },
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          final details = state.details;
          if (details == null) {
            return AppErrorState(
              message: l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () =>
                  context.read<StudentPaymentCubit>().loadOptions(sessionId),
            );
          }
          return _StudentPaymentContent(
            details: details,
            working: state.working,
          );
        },
      ),
    );
  }
}

class _StudentPaymentContent extends StatefulWidget {
  const _StudentPaymentContent({required this.details, required this.working});
  final StudentPaymentDetails details;
  final bool working;

  @override
  State<_StudentPaymentContent> createState() => _StudentPaymentContentState();
}

class _StudentPaymentContentState extends State<_StudentPaymentContent>
    with WidgetsBindingObserver {
  static const _maxReceiptBytes = 10 * 1024 * 1024;
  final _amountController = TextEditingController();
  final _picker = ImagePicker();
  String? _selectedType;
  XFile? _receipt;
  bool _refreshAfterCheckout = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final types = _availableTypes(widget.details.options);
    if (types.isNotEmpty) {
      _selectedType = types.first;
      _amountController.text = _defaultAmount(
        widget.details.options,
        types.first,
      ).toStringAsFixed(2);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _amountController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !_refreshAfterCheckout) return;
    _refreshAfterCheckout = false;
    unawaited(_refreshAfterCheckoutReturn());
  }

  Future<void> _refreshAfterCheckoutReturn() async {
    await context.read<StudentPaymentCubit>().loadOptions(
      widget.details.options.sessionId,
    );
    if (!mounted) return;
    showAppSnackBar(
      context,
      message: AppLocalizations.of(context)!.studentPaymentPaymobPending,
      type: AppSnackBarType.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final options = widget.details.options;
    final types = _availableTypes(options);
    final selected = types.contains(_selectedType) ? _selectedType : null;
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
      children: [
        AppCard(
          child: Text(
            options.groupName,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: 10),
        StudentOutstandingHero(amount: options.totalOutstanding),
        const SizedBox(height: 12),
        AppCard(child: StudentAccountBalances(options: options)),
        const SizedBox(height: 16),
        if (options.debts.isNotEmpty) ...[
          Text(
            l10n.studentPaymentDebts,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ...options.debts
              .where((debt) => debt.outstandingAmount > 0)
              .map((debt) => StudentDebtCard(debt: debt)),
          const SizedBox(height: 8),
        ],
        if (options.recentPayments.isNotEmpty) ...[
          Text(
            l10n.studentPaymentHistory,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ...options.recentPayments.map(
            (payment) => StudentPaymentHistoryCard(payment: payment),
          ),
          const SizedBox(height: 8),
        ],
        if (widget.details.instaPay != null) ...[
          Text(
            l10n.studentPaymentInstaPay,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          StudentInstaPayPanel(details: widget.details.instaPay!),
          const SizedBox(height: 16),
        ] else ...[
          AppCard(child: Text(l10n.studentPaymentNoInstaPay)),
          const SizedBox(height: 12),
        ],
        if (types.isNotEmpty) ...[
          Text(
            l10n.studentPaymentType,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: types
                .map(
                  (type) => StudentPaymentTypeChip(
                    type: type,
                    selected: selected == type,
                    onTap: () => _selectType(type),
                  ),
                )
                .toList(growable: false),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: l10n.studentPaymentAmount,
              prefixIcon: const Icon(Icons.payments_outlined),
            ),
          ),
          const SizedBox(height: 12),
          if (widget.details.instaPay != null) ...[
            StudentReceiptPicker(
              receipt: _receipt,
              onPick: _showReceiptSources,
            ),
            const SizedBox(height: 12),
            AppButton(
              label: l10n.studentPaymentSubmitReceipt,
              icon: Icons.upload_file_outlined,
              isLoading: widget.working,
              onPressed:
                  !_validReceiptAmount || _receipt == null || selected == null
                  ? null
                  : _submitReceipt,
            ),
            const SizedBox(height: 12),
          ],
          if (AppConfig.paymobOnlineIntegration != null)
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.studentPaymentPaymob,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  AppButton(
                    label: l10n.studentPaymentPaymobCheckout,
                    icon: Icons.open_in_browser_rounded,
                    isLoading: widget.working,
                    onPressed: !_validReceiptAmount || selected == null
                        ? null
                        : _startPaymobCheckout,
                  ),
                ],
              ),
            ),
        ] else ...[
          AppCard(child: Text(l10n.studentPaymentNoPayableOptions)),
        ],
      ],
    );
  }

  bool get _validReceiptAmount {
    final raw = _amountController.text.trim();
    final amount = double.tryParse(raw);
    return amount != null &&
        amount > 0 &&
        RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(raw);
  }

  List<String> _availableTypes(FinancialPaymentOptions options) {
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

  double _defaultAmount(FinancialPaymentOptions options, String type) =>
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

  void _selectType(String type) => setState(() {
    _selectedType = type;
    _amountController.text = _defaultAmount(
      widget.details.options,
      type,
    ).toStringAsFixed(2);
  });

  Future<void> _pickReceipt(ImageSource source) async {
    if (widget.working) return;
    XFile? image;
    try {
      image = await _picker.pickImage(source: source);
    } catch (_) {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: AppLocalizations.of(context)!.authGenericError,
        type: AppSnackBarType.error,
      );
      return;
    }
    if (image == null || !mounted) return;
    final name = image.name.toLowerCase();
    final validExtension = [
      '.jpg',
      '.jpeg',
      '.png',
      '.webp',
    ].any(name.endsWith);
    if (!validExtension || await image.length() > _maxReceiptBytes) {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: validExtension
            ? AppLocalizations.of(context)!.studentPaymentReceiptTooLarge
            : AppLocalizations.of(context)!.studentPaymentReceiptInvalid,
        type: AppSnackBarType.error,
      );
      return;
    }
    setState(() => _receipt = image);
  }

  Future<void> _showReceiptSources() async {
    final l10n = AppLocalizations.of(context)!;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(l10n.studentPaymentCamera),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.studentPaymentGallery),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source != null) await _pickReceipt(source);
  }

  Future<void> _submitReceipt() async {
    final receipt = _receipt;
    final type = _selectedType;
    final amount = double.tryParse(_amountController.text.trim());
    if (receipt == null || type == null || amount == null) return;
    await context.read<StudentPaymentCubit>().submitReceipt(
      sessionId: widget.details.options.sessionId,
      type: type,
      amount: amount,
      filePath: receipt.path,
      fileName: receipt.name,
    );
  }

  Future<void> _startPaymobCheckout() async {
    final integration = AppConfig.paymobOnlineIntegration;
    final type = _selectedType;
    final amount = double.tryParse(_amountController.text.trim());
    if (integration == null ||
        type == null ||
        amount == null ||
        widget.working) {
      return;
    }

    final cubit = context.read<StudentPaymentCubit>();
    await cubit.createPaymobIntent(
      sessionId: widget.details.options.sessionId,
      type: type,
      amount: amount,
      integration: integration,
      idempotencyKey: _newIdempotencyKey(),
    );
    if (!mounted) return;

    final intent = cubit.state.paymobIntent;
    if (intent == null) return;
    final clientSecret = intent.clientSecret?.trim();
    final publicKey = intent.publicKey?.trim();
    final base = Uri.tryParse(AppConfig.paymobBaseUrl.trim());
    if (clientSecret == null ||
        clientSecret.isEmpty ||
        publicKey == null ||
        publicKey.isEmpty ||
        base == null ||
        base.scheme != 'https' ||
        base.host.isEmpty ||
        base.userInfo.isNotEmpty) {
      showAppSnackBar(
        context,
        message: AppLocalizations.of(context)!.studentPaymentPaymobKeysMissing,
        type: AppSnackBarType.error,
      );
      return;
    }

    final checkoutUri = base.replace(
      path: '/unifiedcheckout/',
      queryParameters: {'publicKey': publicKey, 'clientSecret': clientSecret},
      fragment: '',
    );
    _refreshAfterCheckout = true;
    var opened = false;
    try {
      opened = await launchUrl(
        checkoutUri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }
    if (!mounted) return;
    if (!opened) {
      _refreshAfterCheckout = false;
      showAppSnackBar(
        context,
        message: AppLocalizations.of(context)!.studentPaymentPaymobOpenFailed,
        type: AppSnackBarType.error,
      );
    }
  }

  String _newIdempotencyKey() {
    final random = Random.secure();
    return List.generate(
      4,
      (_) => random.nextInt(1 << 32).toRadixString(16).padLeft(8, '0'),
    ).join();
  }
}
