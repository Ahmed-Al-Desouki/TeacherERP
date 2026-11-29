import 'package:flutter/material.dart';

import 'auth_feedback_notice.dart';
import '../../../../l10n/app_localizations.dart';

class PasswordFailureMessage extends StatelessWidget {
  const PasswordFailureMessage({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => AuthFeedbackNotice(
    title: AppLocalizations.of(context)!.authGenericErrorTitle,
    message: message,
  );
}
