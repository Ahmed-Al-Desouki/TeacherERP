import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/utils/instapay_link.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/core/widgets/app_text_field.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'instapay_settings_cubit.dart';
import 'instapay_settings_widgets.dart';

class InstaPaySettingsScreen extends StatelessWidget {
  const InstaPaySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<InstaPaySettingsCubit>()..load(),
    child: const _InstaPaySettingsBody(),
  );
}

class _InstaPaySettingsBody extends StatefulWidget {
  const _InstaPaySettingsBody();

  @override
  State<_InstaPaySettingsBody> createState() => _InstaPaySettingsBodyState();
}

class _InstaPaySettingsBodyState extends State<_InstaPaySettingsBody> {
  final _formKey = GlobalKey<FormState>();
  final _linkController = TextEditingController();
  final _picker = ImagePicker();
  XFile? _selectedQr;

  @override
  void dispose() {
    _linkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(l10n.financeInstaPaySettingsTitle),
      ),
      body: BlocConsumer<InstaPaySettingsCubit, InstaPaySettingsState>(
        listenWhen: (previous, current) =>
            previous.settings != current.settings ||
            previous.saveSequence != current.saveSequence,
        listener: (context, state) {
          final settings = state.settings;
          if (settings != null) _linkController.text = settings.link;
          if (state.saveSequence > 0) {
            final saved = !state.saveError;
            if (saved) setState(() => _selectedQr = null);
            showAppSnackBar(
              context,
              message: saved
                  ? l10n.financeInstaPaySaved
                  : state.errorMessage ?? l10n.authGenericError,
              type: saved ? AppSnackBarType.success : AppSnackBarType.error,
            );
          }
        },
        builder: (context, state) {
          if (state.loading && state.settings == null) {
            return const InstaPaySettingsLoading();
          }
          if (state.loadError && state.settings == null) {
            return AppErrorState(
              message: state.errorMessage ?? l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () => context.read<InstaPaySettingsCubit>().load(),
            );
          }
          return _form(context, state, l10n);
        },
      ),
    );
  }

  Widget _form(
    BuildContext context,
    InstaPaySettingsState state,
    AppLocalizations l10n,
  ) {
    final image = _selectedQr != null
        ? Image.file(File(_selectedQr!.path), fit: BoxFit.contain)
        : state.settings?.qrImageUrl.isNotEmpty == true
        ? Image.network(
            state.settings!.qrImageUrl,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => const InstaPayQrPlaceholder(),
          )
        : const InstaPayQrPlaceholder();
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
        children: [
          InstaPayQrPanel(
            image: image,
            title: l10n.financeInstaPayQrImage,
            changeLabel: l10n.financeInstaPayChangeQr,
            onChange: state.working ? null : _showImageSources,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _linkController,
            label: l10n.financeInstaPayLink,
            prefixIcon: Icons.link_rounded,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.done,
            maxLength: 2048,
            enabled: !state.working,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.financeInstaPayLinkRequired;
              }
              if (value.length > 2048) {
                return l10n.financeInstaPayLinkTooLong;
              }
              if (!isValidInstaPayPaymentLink(value)) {
                return l10n.financeInstaPayLinkInvalid;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          AppButton(
            label: l10n.financeInstaPaySave,
            icon: Icons.save_outlined,
            variant: AppButtonVariant.primaryGradient,
            isLoading: state.working,
            onPressed: state.working ? null : _save,
            isExpanded: true,
          ),
        ],
      ),
    );
  }

  Future<void> _showImageSources() async {
    final l10n = AppLocalizations.of(context)!;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(l10n.studentPaymentCamera),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.studentPaymentGallery),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    try {
      final image = await _picker.pickImage(source: source);
      if (image == null || !mounted) return;
      if (image.name.length > 256) {
        showAppSnackBar(
          context,
          message: l10n.financeInstaPayFileNameTooLong,
          type: AppSnackBarType.error,
        );
        return;
      }
      setState(() => _selectedQr = image);
    } catch (_) {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: l10n.authGenericError,
        type: AppSnackBarType.error,
      );
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final selected = _selectedQr;
    await context.read<InstaPaySettingsCubit>().save(
      link: _linkController.text.trim(),
      qrImagePath: selected?.path,
      fileName: selected?.name,
    );
  }
}
