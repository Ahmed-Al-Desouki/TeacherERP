import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_text_field.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_error_notice.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/pending_teacher_qr_banner.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/storage/secure_storage_helper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.initialEmail,
    this.showVerifiedMessage = false,
  });

  final String? initialEmail;
  final bool showVerifiedMessage;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with WidgetsBindingObserver {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late Future<Map<String, String>?> _pendingQrFuture;
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _emailController = TextEditingController(text: widget.initialEmail ?? '');
    _refreshPendingQr();
  }

  void _refreshPendingQr() {
    _pendingQrFuture = SecureStorageHelper.getPendingTeacherRequestQr();
  }

  Future<void> _dismissPendingQr() async {
    await SecureStorageHelper.clearPendingTeacherRequestQr();
    if (mounted) setState(_refreshPendingQr);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      setState(_refreshPendingQr);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSucceeded &&
            (state.action == AuthAction.login ||
                state.action == AuthAction.googleSignIn)) {
          context.go(AppRouter.kSplash);
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        final isGoogleLoading =
            state is AuthLoading && state.action == AuthAction.googleSignIn;
        return AuthPageShell(
          title: strings.authWelcomeBack,
          subtitle: strings.authLoginSubtitle,
          child: AutofillGroup(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FutureBuilder<Map<String, String>?>(
                    future: _pendingQrFuture,
                    builder: (context, snapshot) {
                      if (snapshot.data == null) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: PendingTeacherQrBanner(
                          onOpen: () => context.go(
                            AppRouter.kTeacherRequest,
                            extra: true,
                          ),
                          onDismiss: _dismissPendingQr,
                        ),
                      );
                    },
                  ),
                  if (widget.showVerifiedMessage) ...[
                    Container(
                      padding: const EdgeInsetsDirectional.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        strings.authStudentVerified,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  AppTextField(
                    label: strings.email,
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    prefixIcon: Icons.email_outlined,
                    autofillHints: const [AutofillHints.username],
                    validator: (value) => _emailError(value, strings),
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: strings.password,
                    controller: _passwordController,
                    obscureText: true,
                    showObscureTooltip: strings.showPassword,
                    hideObscureTooltip: strings.hidePassword,
                    textInputAction: TextInputAction.done,
                    prefixIcon: Icons.lock_outline,
                    autofillHints: const [AutofillHints.password],
                    validator: (value) => value == null || value.isEmpty
                        ? strings.authPasswordRequired
                        : null,
                    onFieldSubmitted: (_) => _submit(context),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: isLoading
                          ? null
                          : () => context.push(AppRouter.kPasswordReset),
                      child: Text(strings.authForgotPassword),
                    ),
                  ),
                  AuthErrorNotice(state: state),
                  const SizedBox(height: 12),
                  AppButton(
                    label: strings.login,
                    variant: AppButtonVariant.primaryGradient,
                    isExpanded: true,
                    isLoading:
                        state is AuthLoading &&
                        state.action == AuthAction.login,
                    onPressed: isLoading ? null : () => _submit(context),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 12,
                        ),
                        child: Text(strings.authOrContinueWith),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    label: strings.authContinueWithGoogle,
                    variant: AppButtonVariant.secondary,
                    icon: Icons.g_mobiledata,
                    isExpanded: true,
                    isLoading: isGoogleLoading,
                    onPressed: isLoading
                        ? null
                        : () => context.read<AuthCubit>().googleSignIn(),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(strings.authNoAccount),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () => context.push(AppRouter.kRegisterStudent),
                        child: Text(strings.authCreateAccount),
                      ),
                    ],
                  ),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(strings.authAssistantAccount),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () => context.push(AppRouter.kActivateAssistant),
                        child: Text(strings.authActivateAssistant),
                      ),
                    ],
                  ),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(strings.teacherRequestLoginPrompt),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () => context.push(AppRouter.kTeacherRequest),
                        child: Text(strings.teacherRequestEntry),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String? _emailError(String? value, AppLocalizations strings) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return strings.fieldRequired;
    if (email.length > 256) return strings.authEmailTooLong;
    if (!_isEmail(email)) return strings.invalidEmail;
    return null;
  }

  bool _isEmail(String email) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);

  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    TextInput.finishAutofillContext();
    context.read<AuthCubit>().login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }
}
