import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_text_field.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_error_notice.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_otp_input.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import '../../../../core/routing/app_router.dart';

class AssistantActivationScreen extends StatefulWidget {
  const AssistantActivationScreen({super.key});

  @override
  State<AssistantActivationScreen> createState() =>
      _AssistantActivationScreenState();
}

class _AssistantActivationScreenState extends State<AssistantActivationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSucceeded &&
            state.action == AuthAction.activateAssistant) {
          Future<void>.delayed(const Duration(milliseconds: 520), () {
            if (!context.mounted) return;
            context.go(AppRouter.kOnboarding, extra: 'password');
          });
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return AuthPageShell(
          title: strings.authActivateAssistant,
          subtitle: strings.authActivationSubtitle,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: strings.email,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  prefixIcon: Icons.email_outlined,
                  validator: (value) => _emailError(value, strings),
                ),
                const SizedBox(height: 16),
                AuthOtpInput(
                  label: strings.passwordOtp,
                  controller: _otpController,
                  isVerified:
                      state is AuthSucceeded &&
                      state.action == AuthAction.activateAssistant,
                  validator: (value) => _otpError(value, strings),
                  onSubmitted: (_) => _submit(context),
                ),
                const SizedBox(height: 12),
                AuthErrorNotice(state: state),
                const SizedBox(height: 12),
                AppButton(
                  label: strings.authActivateAssistant,
                  variant: AppButtonVariant.primaryGradient,
                  isExpanded: true,
                  isLoading:
                      state is AuthLoading &&
                      state.action == AuthAction.activateAssistant,
                  onPressed: isLoading ? null : () => _submit(context),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: isLoading
                      ? null
                      : () => context.go(AppRouter.kLogin),
                  child: Text(strings.login),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String? _emailError(String? value, AppLocalizations strings) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return strings.fieldRequired;
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
      return strings.invalidEmail;
    }
    return null;
  }

  String? _otpError(String? value, AppLocalizations strings) {
    final otp = value ?? '';
    if (!RegExp(r'^[0-9]{6}$').hasMatch(otp)) return strings.authOtpInvalid;
    return null;
  }

  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    TextInput.finishAutofillContext();
    context.read<AuthCubit>().activateAssistant(
      email: _emailController.text.trim(),
      otpCode: _otpController.text,
    );
  }
}
