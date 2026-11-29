import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/show_snack_bar.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_state_widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/profile_cubit/profile_cubit.dart';
import '../controllers/profile_cubit/profile_state.dart';
import '../widgets/auth_error_notice.dart';
import '../widgets/auth_feedback_notice.dart';
import '../widgets/auth_page_shell.dart';
import '../widgets/onboarding_logout_action.dart';
import '../widgets/profile_completion_fields.dart';

class ProfileCompletionScreen extends StatefulWidget {
  const ProfileCompletionScreen({super.key});

  @override
  State<ProfileCompletionScreen> createState() =>
      _ProfileCompletionScreenState();
}

class _ProfileCompletionScreenState extends State<ProfileCompletionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _guardianNameController = TextEditingController();
  final _guardianPhoneController = TextEditingController();
  final _imagePicker = ImagePicker();
  final _completionPercentage = ValueNotifier<int>(0);
  String? _gender;
  String? _relation;
  DateTime? _dateOfBirth;
  Uint8List? _imageBytes;
  String? _imageName;
  bool _profileInitialized = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _guardianNameController.dispose();
    _guardianPhoneController.dispose();
    _completionPercentage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        final profile = state.profile;
        if (profile != null && !_profileInitialized) {
          _phoneController.text = profile.phoneNumber ?? '';
          _guardianNameController.text = profile.guardian?.name ?? '';
          _guardianPhoneController.text = profile.guardian?.phoneNumber ?? '';
          _gender = profile.gender;
          _relation = profile.guardian?.relation;
          _dateOfBirth = profile.dateOfBirth;
          _profileInitialized = true;
          _updateCompletionPercentage();
        }
        if (state.status == ProfileStatus.saved) {
          context.go('${AppRouter.kOnboarding}?flow=role');
        }
      },
      builder: (context, state) {
        if (state.status == ProfileStatus.initial ||
            state.status == ProfileStatus.loading) {
          return const OnboardingLogoutScaffold(body: AppLoadingState());
        }
        final profile = state.profile;
        if (state.status == ProfileStatus.failure && profile == null) {
          return OnboardingLogoutScaffold(
            body: AppErrorState(
              title: strings.profileCompletionTitle,
              message: AuthErrorNotice.localizedMessage(
                strings,
                state.failure!,
              ),
              retryLabel: strings.profileLoadRetry,
              onRetry: context.read<ProfileCubit>().load,
            ),
          );
        }
        if (profile == null) {
          return const OnboardingLogoutScaffold(body: AppLoadingState());
        }

        return AuthPageShell(
          title: strings.profileCompletionTitle,
          subtitle: strings.profileCompletionSubtitle,
          showLogoutAction: true,
          overlapWidget: AppAvatar(
            semanticLabel: strings.profile,
            displayName: profile.fullName,
            image: _imageBytes != null ? MemoryImage(_imageBytes!) : null,
            imageUrl: profile.profileImageUrl,
            showCamera: true,
            onTap: state.status == ProfileStatus.saving ? null : _chooseImage,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.failure != null) ...[
                  AuthFeedbackNotice(
                    title: strings.authGenericErrorTitle,
                    message: AuthErrorNotice.localizedMessage(
                      strings,
                      state.failure!,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                ProfileCompletionFields(
                  profile: profile,
                  completionPercentage: _completionPercentage,
                  phoneController: _phoneController,
                  guardianNameController: _guardianNameController,
                  guardianPhoneController: _guardianPhoneController,
                  gender: _gender,
                  relation: _relation,
                  dateOfBirth: _dateOfBirth,
                  onGenderChanged: (value) => _gender = value,
                  onRelationChanged: (value) {
                    _relation = value;
                    _updateCompletionPercentage();
                  },
                  onDateSelected: (value) =>
                      setState(() => _dateOfBirth = value),
                  onProgressChanged: _updateCompletionPercentage,
                ),
                const SizedBox(height: 18),
                AppButton(
                  label: strings.profileSaveContinue,
                  variant: AppButtonVariant.primaryGradient,
                  isExpanded: true,
                  isLoading: state.status == ProfileStatus.saving,
                  onPressed: state.status == ProfileStatus.saving
                      ? null
                      : _submit,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _chooseImage() async {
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
      final image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1200,
      );
      if (image == null || !mounted) return;
      final bytes = await image.readAsBytes();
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
        _imageBytes = bytes;
        _imageName = image.name;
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

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<ProfileCubit>().complete(
      phoneNumber: _phoneController.text.trim(),
      guardianName: _guardianNameController.text.trim(),
      guardianPhoneNumber: _guardianPhoneController.text.trim(),
      guardianRelation: _relation!,
      gender: _gender,
      dateOfBirth: _dateOfBirth,
      profileImageBytes: _imageBytes,
      profileImageName: _imageName,
    );
  }

  void _updateCompletionPercentage() {
    final completedFields = [
      ProfileCompletionInputRules.isValidEgyptianPhone(_phoneController.text),
      _guardianNameController.text.trim().length >= 2 &&
          _guardianNameController.text.trim().length <= 100,
      ProfileCompletionInputRules.isValidEgyptianPhone(
            _guardianPhoneController.text,
          ) &&
          ProfileCompletionInputRules.normalizeEgyptianPhone(
                _guardianPhoneController.text,
              ) !=
              ProfileCompletionInputRules.normalizeEgyptianPhone(
                _phoneController.text,
              ),
      _relation != null,
    ].where((isComplete) => isComplete).length;
    _completionPercentage.value = completedFields * 25;
  }
}
