import 'package:flutter/material.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import 'auth_otp_input.dart';

class TeacherRequestOtpPanel extends StatelessWidget {
  const TeacherRequestOtpPanel({
    super.key,
    required this.formKey,
    required this.email,
    required this.controller,
    required this.isLoading,
    required this.otpRemainingSeconds,
    required this.resendRemainingSeconds,
    required this.onVerify,
    required this.onResend,
    required this.onBack,
  });

  final String email;
  final GlobalKey<FormState> formKey;
  final TextEditingController controller;
  final bool isLoading;
  final int otpRemainingSeconds;
  final int resendRemainingSeconds;
  final VoidCallback onVerify;
  final VoidCallback onResend;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(12),
            child: Row(
              children: [
                Icon(Icons.mark_email_read_outlined, color: scheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    email,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.start,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        AuthOtpInput(
          controller: controller,
          label: strings.passwordOtp,
          isVerified: false,
          validator: (value) => RegExp(r'^\d{6}$').hasMatch(value ?? '')
              ? null
              : strings.authOtpInvalid,
          onSubmitted: (_) => _verify(),
        ),
        const SizedBox(height: 8),
        Text(
          otpRemainingSeconds == 0
              ? strings.teacherRequestCodeExpired
              : '${strings.passwordCodeExpires} ${_formatTime(otpRemainingSeconds)}',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: otpRemainingSeconds == 0
                ? scheme.error
                : scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 18),
        AppButton(
          label: strings.teacherRequestVerify,
          variant: AppButtonVariant.primaryGradient,
          icon: Icons.verified_user_outlined,
          isExpanded: true,
          isLoading: isLoading,
          onPressed: isLoading || otpRemainingSeconds == 0 ? null : _verify,
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: isLoading || resendRemainingSeconds > 0 ? null : onResend,
          child: Text(
            resendRemainingSeconds > 0
                ? '${strings.teacherRequestResend} (${_formatTime(resendRemainingSeconds)})'
                : strings.teacherRequestResend,
          ),
        ),
        TextButton.icon(
          onPressed: isLoading ? null : onBack,
          icon: const Icon(Icons.edit_outlined, size: 18),
          label: Text(strings.teacherRequestEditDetails),
        ),
        ],
      ),
    );
  }

  void _verify() {
    if (formKey.currentState?.validate() ?? false) onVerify();
  }

  String _formatTime(int value) {
    final minutes = (value ~/ 60).toString().padLeft(2, '0');
    final seconds = (value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
