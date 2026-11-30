import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/enrollment_models.dart';
import 'enrollment_cubit.dart';
import 'enrollment_dialogs.dart';

Future<bool> requestEnrollmentByCode({
  required BuildContext context,
  required EnrollmentCubit cubit,
}) async {
  final code = await showEnrollmentCodeDialog(context);
  if (code == null || !context.mounted) return false;
  final success = await cubit.requestGroupByCode(code);
  if (!context.mounted) return success;
  final strings = AppLocalizations.of(context)!;
  if (success) {
    showAppSnackBar(
      context,
      message: strings.enrollmentRequestSent,
      type: AppSnackBarType.success,
    );
  } else {
    _showActionError(context, cubit);
  }
  return success;
}

Future<bool> approveEnrollmentRequest({
  required BuildContext context,
  required EnrollmentCubit cubit,
  required StaffEnrollmentRequest request,
  bool confirm = true,
}) async {
  final strings = AppLocalizations.of(context)!;
  if (confirm) {
    final accepted = await showEnrollmentConfirmation(
      context,
      title: strings.enrollmentConfirmApproveTitle,
      body: strings.enrollmentConfirmApproveBody,
      confirmLabel: strings.enrollmentApprove,
    );
    if (!accepted || !context.mounted) return false;
  }
  final success = await cubit.approveRequest(request.id);
  if (!context.mounted) return success;
  if (success) {
    showAppSnackBar(
      context,
      message: strings.enrollmentRequestApproved,
      type: AppSnackBarType.success,
    );
  } else {
    _showActionError(context, cubit);
  }
  return success;
}

Future<bool> rejectEnrollmentRequest({
  required BuildContext context,
  required EnrollmentCubit cubit,
  required StaffEnrollmentRequest request,
}) async {
  final note = await showEnrollmentRejectDialog(context);
  if (note == null || !context.mounted) return false;
  final success = await cubit.rejectRequest(
    request.id,
    note: note.trim().isEmpty ? null : note.trim(),
  );
  if (!context.mounted) return success;
  final strings = AppLocalizations.of(context)!;
  if (success) {
    showAppSnackBar(
      context,
      message: strings.enrollmentRequestRejected,
      type: AppSnackBarType.success,
    );
  } else {
    _showActionError(context, cubit);
  }
  return success;
}

Future<bool> cancelStudentEnrollmentRequest({
  required BuildContext context,
  required EnrollmentCubit cubit,
  required StudentEnrollmentRequest request,
}) async {
  final strings = AppLocalizations.of(context)!;
  final accepted = await showEnrollmentConfirmation(
    context,
    title: strings.enrollmentConfirmCancelTitle,
    body: strings.enrollmentConfirmCancelBody,
    confirmLabel: strings.enrollmentCancelRequest,
  );
  if (!accepted || !context.mounted) return false;
  final success = await cubit.cancelRequest(request.id);
  if (!context.mounted) return success;
  if (success) {
    showAppSnackBar(
      context,
      message: strings.enrollmentRequestCancelled,
      type: AppSnackBarType.success,
    );
  } else {
    _showActionError(context, cubit);
  }
  return success;
}

Future<bool> handleEnrollmentSwipe({
  required BuildContext context,
  required EnrollmentCubit cubit,
  required StaffEnrollmentRequest request,
  required DismissDirection direction,
}) {
  HapticFeedback.selectionClick();
  return direction == DismissDirection.startToEnd
      ? approveEnrollmentRequest(
          context: context,
          cubit: cubit,
          request: request,
        )
      : rejectEnrollmentRequest(
          context: context,
          cubit: cubit,
          request: request,
        );
}

void _showActionError(BuildContext context, EnrollmentCubit cubit) {
  final error = cubit.state.actionError;
  if (error == null || error.isEmpty) return;
  showAppSnackBar(context, message: error, type: AppSnackBarType.error);
}
