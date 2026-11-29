import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/app_semantic_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/password_lifecycle_cubit/password_lifecycle_cubit.dart';
import '../controllers/password_lifecycle_cubit/password_lifecycle_state.dart';
import '../widgets/auth_error_notice.dart';
import '../widgets/auth_page_shell.dart';
import '../widgets/password_lifecycle_fields.dart';
import '../widgets/password_failure_message.dart';

class PasswordLifecycleScreen extends StatefulWidget {
  const PasswordLifecycleScreen({super.key, this.updateMode});

  final PasswordUpdateMode? updateMode;

  @override
  State<PasswordLifecycleScreen> createState() =>
      _PasswordLifecycleScreenState();
}

class _PasswordLifecycleScreenState extends State<PasswordLifecycleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<PasswordLifecycleCubit, PasswordLifecycleState>(
        builder: (context, state) {
          final strings = AppLocalizations.of(context)!;
          final title = _title(strings);
          final subtitle = _subtitle(strings, state);
          return AuthPageShell(
            title: title,
            subtitle: subtitle,
            showLogoutAction: widget.updateMode != null,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (state.failure != null) ...[
                    PasswordFailureMessage(
                      message: AuthErrorNotice.localizedMessage(
                        strings,
                        state.failure!,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  PasswordLifecycleFields(
                    state: state,
                    strings: strings,
                    emailController: _emailController,
                    otpController: _otpController,
                    currentPasswordController: _currentPasswordController,
                    newPasswordController: _newPasswordController,
                    confirmPasswordController: _confirmPasswordController,
                    emailValidator: (value) => _emailError(value, strings),
                    otpValidator: (value) => _otpError(value, strings),
                    passwordValidator: (value) =>
                        _passwordError(value, strings),
                    confirmPasswordValidator: (value) =>
                        value != _newPasswordController.text
                        ? strings.passwordMismatch
                        : null,
                    onEmailSubmitted: () => _submit(context, state),
                    onOtpSubmitted: () => _submit(context, state),
                    onPasswordSubmitted: () => _submit(
                      context,
                      context.read<PasswordLifecycleCubit>().state,
                    ),
                    onResend: () =>
                        context.read<PasswordLifecycleCubit>().resendCode(),
                  ),
                  if (state.stage == PasswordLifecycleStage.completed)
                    _completion(strings, state),
                  if (state.stage != PasswordLifecycleStage.completed) ...[
                    const SizedBox(height: 16),
                    _primaryAction(context, strings, state),
                  ] else ...[
                    const SizedBox(height: 16),
                    AppButton(
                      label: widget.updateMode == null
                          ? strings.passwordResetBackToLogin
                          : strings.passwordDone,
                      variant: AppButtonVariant.primaryGradient,
                      isExpanded: true,
                      onPressed: () {
                        if (widget.updateMode == null) {
                          context.go(AppRouter.kLogin);
                        } else {
                          context.pop();
                        }
                      },
                    ),
                  ],
                  if (widget.updateMode == null &&
                      state.stage != PasswordLifecycleStage.completed) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: state.isLoading
                          ? null
                          : () => context.go(AppRouter.kLogin),
                      child: Text(strings.passwordResetBackToLogin),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      );

  Widget _completion(AppLocalizations strings, PasswordLifecycleState _) {
    final isReset = widget.updateMode == null;
    return Column(
      children: [
        Icon(
          Icons.check_circle_rounded,
          size: 56,
          color: Theme.of(context).extension<AppSemanticColors>()!.success,
        ),
        const SizedBox(height: 12),
        Text(
          isReset
              ? strings.passwordResetSuccess
              : strings.passwordUpdateSuccess,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _primaryAction(
    BuildContext context,
    AppLocalizations strings,
    PasswordLifecycleState state,
  ) {
    final label = switch (state.stage) {
      PasswordLifecycleStage.requestCode => strings.passwordResetSendCode,
      PasswordLifecycleStage.verifyCode => strings.passwordResetVerifyCode,
      PasswordLifecycleStage.setNewPassword => strings.passwordResetSave,
      PasswordLifecycleStage.update =>
        state.updateMode == PasswordUpdateMode.set
            ? strings.passwordSetTitle
            : strings.passwordChangeTitle,
      PasswordLifecycleStage.completed => strings.passwordUpdateSuccess,
    };
    return AppButton(
      label: label,
      successLabel: strings.passwordUpdateSuccess,
      variant: AppButtonVariant.primaryGradient,
      isExpanded: true,
      isLoading: state.isLoading,
      isSuccess:
          state.isSuccess && state.stage == PasswordLifecycleStage.completed,
      onPressed: state.isLoading ? null : () => _submit(context, state),
    );
  }

  void _submit(BuildContext context, PasswordLifecycleState state) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final cubit = context.read<PasswordLifecycleCubit>();
    switch (state.stage) {
      case PasswordLifecycleStage.requestCode:
        cubit.requestReset(_emailController.text);
      case PasswordLifecycleStage.verifyCode:
        cubit.verifyResetOtp(_otpController.text);
      case PasswordLifecycleStage.setNewPassword:
        cubit.resetPassword(_newPasswordController.text);
      case PasswordLifecycleStage.update:
        if (state.updateMode == PasswordUpdateMode.set) {
          cubit.setPassword(_newPasswordController.text);
        } else {
          cubit.changePassword(
            currentPassword: _currentPasswordController.text,
            newPassword: _newPasswordController.text,
          );
        }
      case PasswordLifecycleStage.completed:
        if (widget.updateMode == null) {
          context.go(AppRouter.kLogin);
        }
    }
  }

  String? _emailError(String? value, AppLocalizations strings) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return strings.fieldRequired;
    if (!_isEmail(email)) return strings.invalidEmail;
    return null;
  }

  bool _isEmail(String email) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);

  String? _otpError(String? value, AppLocalizations strings) =>
      RegExp(r'^[0-9]{6}$').hasMatch(value ?? '')
      ? null
      : strings.authOtpInvalid;

  String? _passwordError(String? value, AppLocalizations strings) {
    final password = value ?? '';
    if (password.isEmpty) return strings.authPasswordRequired;
    if (password.length < 6) return strings.passwordTooShort;
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return strings.passwordMissingDigit;
    }
    if (widget.updateMode == PasswordUpdateMode.change &&
        password == _currentPasswordController.text) {
      return strings.passwordMustDiffer;
    }
    return null;
  }

  String _title(AppLocalizations strings) {
    if (widget.updateMode == PasswordUpdateMode.change) {
      return strings.passwordChangeTitle;
    }
    if (widget.updateMode == PasswordUpdateMode.set) {
      return strings.passwordSetTitle;
    }
    return strings.passwordResetTitle;
  }

  String _subtitle(AppLocalizations strings, PasswordLifecycleState state) =>
      state.stage == PasswordLifecycleStage.requestCode
      ? strings.passwordResetSubtitle
      : state.stage == PasswordLifecycleStage.verifyCode
      ? strings.passwordResetCodeSent
      : state.stage == PasswordLifecycleStage.setNewPassword
      ? strings.passwordResetNewPassword
      : '';
}
