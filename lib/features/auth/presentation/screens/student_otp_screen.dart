import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_error_notice.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_otp_input.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import '../../../../core/routing/app_router.dart';

class StudentOtpScreen extends StatefulWidget {
  const StudentOtpScreen({super.key, required this.email});

  final String email;

  @override
  State<StudentOtpScreen> createState() => _StudentOtpScreenState();
}

class _StudentOtpScreenState extends State<StudentOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSucceeded &&
            state.action == AuthAction.verifyStudentOtp) {
          Future<void>.delayed(const Duration(milliseconds: 520), () {
            if (!context.mounted) return;
            context.go(
              Uri(
                path: AppRouter.kLogin,
                queryParameters: {'verified': 'true'},
              ).toString(),
              extra: widget.email,
            );
          });
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return AuthPageShell(
          title: strings.verifyOtp,
          subtitle:
              '${strings.authOtpSent}\n${strings.enterOtpCode}\n${widget.email}',
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthOtpInput(
                  label: strings.passwordOtp,
                  controller: _otpController,
                  isVerified:
                      state is AuthSucceeded &&
                      state.action == AuthAction.verifyStudentOtp,
                  validator: (value) => _otpError(value, strings),
                  onSubmitted: (_) => _submit(context),
                ),
                const SizedBox(height: 12),
                AuthErrorNotice(state: state),
                const SizedBox(height: 12),
                AppButton(
                  label: strings.verifyOtp,
                  variant: AppButtonVariant.primaryGradient,
                  isExpanded: true,
                  isLoading:
                      state is AuthLoading &&
                      state.action == AuthAction.verifyStudentOtp,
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

  String? _otpError(String? value, AppLocalizations strings) {
    final otp = value ?? '';
    if (otp.length != 6 || !RegExp(r'^[0-9]{6}$').hasMatch(otp)) {
      return strings.authOtpInvalid;
    }
    return null;
  }

  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    TextInput.finishAutofillContext();
    context.read<AuthCubit>().verifyStudentOtp(
      email: widget.email,
      otpCode: _otpController.text,
    );
  }
}
