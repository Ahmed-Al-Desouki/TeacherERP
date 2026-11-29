import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/errors/failures.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import '../../../../core/networking/backend_error_mapper.dart';

import 'auth_feedback_notice.dart';

class AuthErrorNotice extends StatelessWidget {
  const AuthErrorNotice({super.key, required this.state});

  final AuthState state;

  @override
  Widget build(BuildContext context) {
    if (state is! AuthFailed) return const SizedBox.shrink();
    final failedState = state as AuthFailed;
    final message = localizedMessage(
      AppLocalizations.of(context)!,
      failedState.failure,
      action: failedState.action,
    );
    return AuthFeedbackNotice(
      title: localizedTitle(AppLocalizations.of(context)!, failedState.action),
      message: message,
    );
  }

  static String localizedTitle(AppLocalizations strings, AuthAction? action) =>
      switch (action) {
        AuthAction.login => strings.authLoginErrorTitle,
        AuthAction.registerStudent => strings.authRegisterErrorTitle,
        AuthAction.verifyStudentOtp => strings.authVerifyErrorTitle,
        AuthAction.activateAssistant => strings.authActivationErrorTitle,
        AuthAction.googleSignIn => strings.authGoogleErrorTitle,
        null => strings.authGenericErrorTitle,
      };

  static String localizedMessage(
    AppLocalizations strings,
    Failure failure, {
    AuthAction? action,
  }) {
    return BackendErrorMapper.map(failure.errorCode, failure.errmessage) ??
        (action == AuthAction.googleSignIn
            ? strings.authGoogleSignInFailed
            : strings.authGenericError);
  }
}
