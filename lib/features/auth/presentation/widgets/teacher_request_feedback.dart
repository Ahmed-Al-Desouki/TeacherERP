import 'package:flutter/material.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/networking/backend_error_mapper.dart';
import 'auth_feedback_notice.dart';
import '../../../../l10n/app_localizations.dart';

class TeacherRequestFeedback extends StatelessWidget {
  const TeacherRequestFeedback({super.key, required this.failure});

  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final error = failure;
    if (error == null) return const SizedBox.shrink();
    final strings = AppLocalizations.of(context)!;
    final message = BackendErrorMapper.map(error.errorCode, error.errmessage) ??
        strings.authGenericError;
    return AuthFeedbackNotice(
      title: strings.authGenericErrorTitle,
      message: message,
    );
  }
}
