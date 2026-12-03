import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_error_response.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/networking/backend_error_mapper.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../l10n/app_localizations.dart';
import 'models/attendance_review.dart';

class AttendanceCashCollectionFlow {
  const AttendanceCashCollectionFlow._();

  static Future<void> collect(
    BuildContext context,
    AttendanceReview review, {
    required ValueChanged<bool> onBusyChanged,
    required VoidCallback onChanged,
    required VoidCallback onCashCollected,
  }) async {
    if (review.cashCollected) {
      onCashCollected();
      return;
    }
    if (review.selectedGroupId == null) return;

    final strings = AppLocalizations.of(context)!;
    final payment = review.paymentCoverage;
    if (payment == null) return;

    String? type = review.cashAttemptType;
    double? amount = review.cashAttemptAmount;
    if (type == null || amount == null) {
      final choices = <_CashChoice>[
        if (payment.canCollectPerSession)
          _CashChoice(
            'PerSession',
            strings.attendanceCashPerSession,
            payment.amountDue > 0
                ? payment.amountDue
                : payment.perSessionPrice ?? 0,
          ),
        if (payment.canCollectMonthlySubscription &&
            payment.monthlyPrice != null &&
            payment.monthlyPrice! > 0)
          _CashChoice(
            'MonthlySubscription',
            strings.attendanceCashMonthly,
            payment.monthlyPrice!,
          ),
      ];
      if (choices.isEmpty) return;
      final selected = choices.length == 1
          ? choices.single
          : await showModalBottomSheet<_CashChoice>(
              context: context,
              showDragHandle: true,
              builder: (sheetContext) => SafeArea(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        strings.attendanceCollectCash,
                        style: Theme.of(sheetContext).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      for (final choice in choices)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                Navigator.pop(sheetContext, choice),
                            icon: const Icon(Icons.payments_outlined),
                            label: Text(
                              '${choice.label} · ${_formatAmount(choice.amount, sheetContext)}',
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
      if (selected == null || !context.mounted) return;

      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(strings.attendanceConfirmCashPayment),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(selected.label),
              const SizedBox(height: 8),
              Text(
                '${strings.attendancePaymentAmount}: ${_formatAmount(selected.amount, dialogContext)}',
                style: Theme.of(
                  dialogContext,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(strings.attendanceCashReceivedConfirm),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(strings.attendanceConfirmCashPayment),
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;

      type = selected.type;
      amount = selected.amount;
      review
        ..cashAttemptKey = _newIdempotencyKey()
        ..cashAttemptType = type
        ..cashAttemptAmount = amount
        ..errorMessage = null;
    }

    if (review.cashAttemptKey == null) return;
    onBusyChanged(true);
    onChanged();
    try {
      await getIt<ApiService>().post(ApiConstants.financeCashPayments, {
        'studentId': review.studentId,
        'sessionId': review.selectedSession?['sessionId']?.toString(),
        'paymentType': type,
        'amount': amount,
        'method': 'Cash',
        'idempotencyKey': review.cashAttemptKey,
      });
      if (!context.mounted) return;
      review
        ..cashCollected = true
        ..errorMessage = null;
      showAppSnackBar(
        context,
        message: strings.attendanceCashPaymentSuccess,
        type: AppSnackBarType.success,
      );
      onChanged();
      onBusyChanged(false);
      onCashCollected();
    } on DioException catch (error) {
      if (!context.mounted) return;
      final apiError = ApiErrorResponse.fromPayload(
        error.response?.data,
        statusCode: error.response?.statusCode,
      );
      review.errorMessage =
          BackendErrorMapper.map(apiError.errorCode, apiError.errorMessage) ??
          apiError.errorMessage ??
          strings.attendanceReviewUnavailable;
      onChanged();
    } catch (_) {
      if (!context.mounted) return;
      review.errorMessage = strings.attendanceReviewUnavailable;
      onChanged();
    } finally {
      if (context.mounted) onBusyChanged(false);
    }
  }

  static String _newIdempotencyKey() {
    final random = Random.secure();
    final suffix = List<int>.generate(
      16,
      (_) => random.nextInt(256),
    ).map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
    return '${DateTime.now().toUtc().microsecondsSinceEpoch}-$suffix';
  }

  static String _formatAmount(double amount, BuildContext context) =>
      NumberFormat.currency(
        locale: Localizations.localeOf(context).toString(),
        name: 'EGP',
        decimalDigits: 2,
      ).format(amount);
}

class _CashChoice {
  const _CashChoice(this.type, this.label, this.amount);

  final String type;
  final String label;
  final double amount;
}
