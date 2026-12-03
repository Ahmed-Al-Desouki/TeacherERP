import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_teacher_erp/core/config/app_config.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'student_payment_cubit.dart';
import 'student_paymob_checkout_screen.dart';

class StudentPaymobFlow {
  const StudentPaymobFlow._();

  static Future<void> start({
    required BuildContext context,
    required String sessionId,
    required String type,
    required double amount,
    required String integration,
    required String idempotencyKey,
  }) async {
    final cubit = context.read<StudentPaymentCubit>();
    await cubit.createPaymobIntent(
      sessionId: sessionId,
      type: type,
      amount: amount,
      integration: integration,
      idempotencyKey: idempotencyKey,
    );
    if (!context.mounted) return;

    final intent = cubit.state.paymobIntent;
    if (intent == null) return;

    final publicKey = intent.publicKey?.trim();
    final clientSecret = intent.clientSecret?.trim();
    final base = Uri.tryParse(AppConfig.paymobBaseUrl.trim());
    final api = Uri.tryParse(AppConfig.apiBaseUrl.trim());
    if (publicKey == null ||
        publicKey.isEmpty ||
        clientSecret == null ||
        clientSecret.isEmpty ||
        !_isSafeHttpsOrigin(base) ||
        !_isSafeHttpsOrigin(api)) {
      _showMessage(
        context,
        AppLocalizations.of(context)!.studentPaymentPaymobKeysMissing,
        AppSnackBarType.error,
      );
      return;
    }

    final checkoutBase = base!;
    final apiBase = api!;
    final checkoutUri = checkoutBase.replace(
      path: '/unifiedcheckout/',
      queryParameters: {'publicKey': publicKey, 'clientSecret': clientSecret},
      fragment: '',
    );
    final returnUri = apiBase.replace(
      path: '/api/paymob/return',
      query: null,
      fragment: null,
    );

    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => StudentPaymobCheckoutScreen(
          checkoutUri: checkoutUri,
          returnUri: returnUri,
        ),
      ),
    );
    if (!context.mounted) return;

    final status = await _refreshUntilFinal(
      cubit: cubit,
      sessionId: sessionId,
      transactionId: intent.transactionId,
    );
    if (!context.mounted) return;

    final l10n = AppLocalizations.of(context)!;
    switch (status) {
      case 'Successful':
        await showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            icon: Icon(
              Icons.check_circle_rounded,
              color: Theme.of(dialogContext).colorScheme.tertiary,
              size: 52,
            ),
            title: Text(l10n.studentPaymentPaymobSuccessTitle),
            content: Text(
              l10n.studentPaymentPaymobSuccessMessage(
                intent.amount.toStringAsFixed(2),
                intent.currency,
              ),
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(l10n.studentPaymentPaymobContinue),
              ),
            ],
          ),
        );
      case 'Failed':
      case 'Voided':
        _showMessage(
          context,
          l10n.studentPaymentPaymobFailed,
          AppSnackBarType.error,
        );
      default:
        _showMessage(
          context,
          l10n.studentPaymentPaymobPending,
          AppSnackBarType.info,
        );
    }
  }

  static bool _isSafeHttpsOrigin(Uri? uri) =>
      uri != null &&
      uri.scheme == 'https' &&
      uri.host.isNotEmpty &&
      uri.userInfo.isEmpty;

  static Future<String?> _refreshUntilFinal({
    required StudentPaymentCubit cubit,
    required String sessionId,
    required String transactionId,
  }) async {
    for (var attempt = 0; attempt < 8; attempt++) {
      if (attempt > 0) {
        await Future<void>.delayed(const Duration(seconds: 2));
      }
      await cubit.loadOptions(sessionId);
      final state = cubit.state;
      if (state.error) return null;
      final payments = state.details?.options.recentPayments;
      if (payments == null) continue;
      for (final payment in payments) {
        if (payment.id == transactionId) {
          if (payment.status == 'Successful' ||
              payment.status == 'Failed' ||
              payment.status == 'Voided') {
            return payment.status;
          }
        }
      }
    }
    return null;
  }

  static void _showMessage(
    BuildContext context,
    String message,
    AppSnackBarType type,
  ) => showAppSnackBar(context, message: message, type: type);
}
