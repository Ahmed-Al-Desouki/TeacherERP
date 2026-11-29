import 'package:flutter/material.dart';

import '../../../../core/widgets/app_countdown_card.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/password_lifecycle_cubit/password_lifecycle_state.dart';
import 'auth_otp_input.dart';

class PasswordLifecycleFields extends StatelessWidget {
  const PasswordLifecycleFields({
    super.key,
    required this.state,
    required this.strings,
    required this.emailController,
    required this.otpController,
    required this.currentPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
    required this.emailValidator,
    required this.otpValidator,
    required this.passwordValidator,
    required this.confirmPasswordValidator,
    required this.onEmailSubmitted,
    required this.onOtpSubmitted,
    required this.onPasswordSubmitted,
    required this.onResend,
  });

  final PasswordLifecycleState state;
  final AppLocalizations strings;
  final TextEditingController emailController;
  final TextEditingController otpController;
  final TextEditingController currentPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;
  final FormFieldValidator<String> emailValidator;
  final FormFieldValidator<String> otpValidator;
  final FormFieldValidator<String> passwordValidator;
  final FormFieldValidator<String> confirmPasswordValidator;
  final VoidCallback onEmailSubmitted;
  final VoidCallback onOtpSubmitted;
  final VoidCallback onPasswordSubmitted;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) => switch (state.stage) {
    PasswordLifecycleStage.requestCode => _emailField(),
    PasswordLifecycleStage.verifyCode => _verifyFields(context),
    PasswordLifecycleStage.setNewPassword => _resetFields(),
    PasswordLifecycleStage.update => _updateFields(),
    PasswordLifecycleStage.completed => const SizedBox.shrink(),
  };

  Widget _emailField() => AppTextField(
    label: strings.email,
    controller: emailController,
    keyboardType: TextInputType.emailAddress,
    textInputAction: TextInputAction.done,
    prefixIcon: Icons.email_outlined,
    autofillHints: const [AutofillHints.email],
    validator: emailValidator,
    onFieldSubmitted: (_) => onEmailSubmitted(),
  );

  Widget _verifyFields(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AppCountdownCard(
        title: strings.passwordCodeExpires,
        remaining: Duration(seconds: state.expiresInSeconds ?? 0),
        total: Duration(
          seconds: (state.expiryTotalSeconds ?? 0) > 0
              ? state.expiryTotalSeconds!
              : 1,
        ),
      ),
      const SizedBox(height: 16),
      AuthOtpInput(
        label: strings.passwordOtp,
        controller: otpController,
        isVerified:
            state.isSuccess &&
            state.action == PasswordLifecycleAction.verifyCode,
        validator: otpValidator,
        onSubmitted: (_) => onOtpSubmitted(),
      ),
      const SizedBox(height: 8),
      Text(
        (state.resendAvailableInSeconds ?? 0) > 0
            ? '${strings.passwordResendIn} ${_formatDuration(state.resendAvailableInSeconds!)}'
            : strings.passwordResetCodeSent,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        textAlign: TextAlign.center,
      ),
      TextButton(
        onPressed: state.isLoading || (state.resendAvailableInSeconds ?? 0) > 0
            ? null
            : onResend,
        child: Text(strings.passwordResend),
      ),
    ],
  );

  Widget _resetFields() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if ((state.expiresInSeconds ?? 0) > 0) ...[
        AppCountdownCard(
          title: strings.passwordCodeExpires,
          remaining: Duration(seconds: state.expiresInSeconds!),
          total: Duration(
            seconds: (state.expiryTotalSeconds ?? 0) > 0
                ? state.expiryTotalSeconds!
                : 1,
          ),
        ),
        const SizedBox(height: 16),
      ],
      _newPasswordField(),
      const SizedBox(height: 16),
      _confirmPasswordField(),
      if ((state.expiresInSeconds ?? 0) == 0) ...[
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.center,
          child: TextButton(
            onPressed: onResend,
            child: Text(strings.passwordResend),
          ),
        ),
      ],
    ],
  );

  Widget _updateFields() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (state.updateMode == PasswordUpdateMode.change) ...[
        AppTextField(
          label: strings.passwordCurrentPassword,
          controller: currentPasswordController,
          obscureText: true,
          showObscureTooltip: strings.showPassword,
          hideObscureTooltip: strings.hidePassword,
          prefixIcon: Icons.lock_outline,
          autofillHints: const [AutofillHints.password],
          validator: (value) => value == null || value.isEmpty
              ? strings.authPasswordRequired
              : null,
        ),
        const SizedBox(height: 16),
      ],
      _newPasswordField(),
      const SizedBox(height: 16),
      _confirmPasswordField(),
    ],
  );

  Widget _newPasswordField() => AppTextField(
    label: strings.passwordResetNewPassword,
    controller: newPasswordController,
    obscureText: true,
    showObscureTooltip: strings.showPassword,
    hideObscureTooltip: strings.hidePassword,
    prefixIcon: Icons.lock_outline,
    autofillHints: const [AutofillHints.newPassword],
    validator: passwordValidator,
  );

  Widget _confirmPasswordField() => AppTextField(
    label: strings.passwordConfirmNew,
    controller: confirmPasswordController,
    obscureText: true,
    showObscureTooltip: strings.showPassword,
    hideObscureTooltip: strings.hidePassword,
    prefixIcon: Icons.lock_reset_outlined,
    autofillHints: const [AutofillHints.newPassword],
    validator: confirmPasswordValidator,
    onFieldSubmitted: (_) => onPasswordSubmitted(),
  );

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainder = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainder.toString().padLeft(2, '0')}';
  }
}
