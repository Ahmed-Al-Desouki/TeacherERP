import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_avatar.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_text_field.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_error_notice.dart';
import 'package:smart_teacher_erp/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import '../../../../core/routing/app_router.dart';

class StudentRegistrationScreen extends StatefulWidget {
  const StudentRegistrationScreen({super.key});

  @override
  State<StudentRegistrationScreen> createState() =>
      _StudentRegistrationScreenState();
}

class _StudentRegistrationScreenState extends State<StudentRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _imagePicker = ImagePicker();
  Uint8List? _profileImageBytes;
  String? _profileImageName;

  @override
  void dispose() {
    _nameController.dispose();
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
            state.action == AuthAction.registerStudent) {
          context.go(AppRouter.kVerifyOtp, extra: _emailController.text.trim());
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return AuthPageShell(
          title: strings.register,
          subtitle: strings.authRegisterSubtitle,
          overlapWidget: AppAvatar(
            semanticLabel: strings.profile,
            size: 80,
            showCamera: true,
            image: _profileImageBytes == null
                ? null
                : MemoryImage(_profileImageBytes!),
            onTap: isLoading ? null : _chooseProfileImage,
          ),
          child: AutofillGroup(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    label: strings.fullName,
                    controller: _nameController,
                    maxLength: 100,
                    textInputAction: TextInputAction.next,
                    prefixIcon: Icons.person_outline,
                    autofillHints: const [AutofillHints.name],
                    validator: (value) {
                      final name = value?.trim() ?? '';
                      return name.isEmpty || name.length > 100
                          ? strings.authInvalidName
                          : null;
                    },
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: strings.email,
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    prefixIcon: Icons.email_outlined,
                    autofillHints: const [AutofillHints.email],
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
                    autofillHints: const [AutofillHints.newPassword],
                    validator: (value) => _passwordError(value, strings),
                    onFieldSubmitted: (_) => _submit(context),
                  ),
                  const SizedBox(height: 12),
                  AuthErrorNotice(state: state),
                  const SizedBox(height: 12),
                  AppButton(
                    label: strings.authCreateAccount,
                    variant: AppButtonVariant.primaryGradient,
                    isExpanded: true,
                    isLoading:
                        state is AuthLoading &&
                        state.action == AuthAction.registerStudent,
                    onPressed: isLoading ? null : () => _submit(context),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: isLoading
                        ? null
                        : () => context.go(AppRouter.kLogin),
                    child: Text(strings.authHaveAccount),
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
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
      return strings.invalidEmail;
    }
    return null;
  }

  String? _passwordError(String? value, AppLocalizations strings) {
    final password = value ?? '';
    if (password.isEmpty) return strings.authPasswordRequired;
    if (password.length < 6) return strings.authPasswordTooShort;
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return strings.authPasswordNeedsDigit;
    }
    return null;
  }

  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    TextInput.finishAutofillContext();
    context.read<AuthCubit>().registerStudent(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      profileImageBytes: _profileImageBytes,
      profileImageName: _profileImageName,
    );
  }

  Future<void> _chooseProfileImage() async {
    final strings = AppLocalizations.of(context)!;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(strings.takePhoto),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(strings.chooseFromGallery),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    try {
      final picked = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1200,
      );
      if (picked == null || !mounted) return;
      final bytes = await picked.readAsBytes();
      if (!mounted) return;
      if (bytes.length > 5 * 1024 * 1024) {
        showAppSnackBar(
          context,
          message: strings.profileImageTooLarge,
          type: AppSnackBarType.error,
        );
        return;
      }
      setState(() {
        _profileImageBytes = bytes;
        _profileImageName = picked.name;
      });
    } on PlatformException {
      if (mounted) {
        showAppSnackBar(
          context,
          message: strings.profileImagePickFailed,
          type: AppSnackBarType.error,
        );
      }
    }
  }
}
