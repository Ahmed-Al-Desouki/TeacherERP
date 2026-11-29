import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/storage/secure_storage_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/teacher_request_cubit/teacher_request_cubit.dart';
import '../controllers/teacher_request_cubit/teacher_request_state.dart';
import '../widgets/auth_page_shell.dart';
import '../widgets/teacher_request_application_panel.dart';
import '../widgets/teacher_request_credential_panel.dart';
import '../widgets/teacher_request_feedback.dart';
import '../widgets/teacher_request_otp_panel.dart';
import '../widgets/teacher_request_progress.dart';
import '../widgets/teacher_request_qr_saver.dart';
import '../widgets/pending_teacher_qr_banner.dart';

class TeacherAccessRequestScreen extends StatefulWidget {
  const TeacherAccessRequestScreen({
    super.key,
    this.restorePendingQrOnOpen = false,
  });

  final bool restorePendingQrOnOpen;

  @override
  State<TeacherAccessRequestScreen> createState() =>
      _TeacherAccessRequestScreenState();
}

class _TeacherAccessRequestScreenState
    extends State<TeacherAccessRequestScreen> {
  late Future<Map<String, String>?> _pendingQrFuture;
  final _formKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _noteController = TextEditingController();
  final _otpController = TextEditingController();
  String? _autoSavedQrToken;

  void _refreshPendingQr() {
    _pendingQrFuture = SecureStorageHelper.getPendingTeacherRequestQr();
  }

  Future<void> _dismissPendingQr(BuildContext context) async {
    await SecureStorageHelper.clearPendingTeacherRequestQr();
    if (!context.mounted) return;
    context.read<TeacherRequestCubit>().returnToApplication();
    if (mounted) setState(_refreshPendingQr);
  }

  @override
  void initState() {
    super.initState();
    _pendingQrFuture = SecureStorageHelper.getPendingTeacherRequestQr();
    if (widget.restorePendingQrOnOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<TeacherRequestCubit>().restorePendingActivationQr();
        }
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _noteController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<TeacherRequestCubit, TeacherRequestState>(
    listenWhen: (previous, current) =>
        current.step != previous.step ||
        (current.step == TeacherRequestStep.credential &&
            current.credential != null &&
            current.credential != previous.credential),
    listener: (context, state) {
      _refreshPendingQr();
      final credential = state.credential;
      if (credential == null || _autoSavedQrToken == credential.token) return;
      _autoSavedQrToken = credential.token;
      unawaited(
        TeacherRequestQrSaver.save(context, credential.token, automatic: true),
      );
    },
    builder: (context, state) {
      final strings = AppLocalizations.of(context)!;
      final (title, subtitle) = switch (state.step) {
        TeacherRequestStep.application => (
          strings.teacherRequestTitle,
          strings.teacherRequestSubtitle,
        ),
        TeacherRequestStep.otp => (
          strings.teacherRequestOtpTitle,
          strings.teacherRequestOtpSubtitle,
        ),
        TeacherRequestStep.credential => (
          strings.teacherRequestQrTitle,
          strings.teacherRequestQrSubtitle,
        ),
      };

      return AuthPageShell(
        title: title,
        subtitle: subtitle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TeacherRequestProgress(activeStep: state.step.index),
            const SizedBox(height: 14),
            _pendingQrAction(context),
            if (state.failure != null) ...[
              const SizedBox(height: 16),
              TeacherRequestFeedback(failure: state.failure),
            ],
            const SizedBox(height: 18),
            AnimatedSwitcher(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOutCubic,
              child: KeyedSubtree(
                key: ValueKey(state.step),
                child: _panelFor(context, state),
              ),
            ),
          ],
        ),
      );
    },
  );

  Widget _panelFor(BuildContext context, TeacherRequestState state) {
    final cubit = context.read<TeacherRequestCubit>();
    return switch (state.step) {
      TeacherRequestStep.application => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TeacherRequestApplicationPanel(
        formKey: _formKey,
        fullNameController: _nameController,
        emailController: _emailController,
        subjectController: _subjectController,
        noteController: _noteController,
        isLoading: state.isLoading,
        onSubmit: () {
          if (!(_formKey.currentState?.validate() ?? false)) return;
          cubit.submit(
            fullName: _nameController.text,
            email: _emailController.text,
            subject: _subjectController.text,
            note: _noteController.text,
          );
        },
        onLogin: () => _returnToLogin(context),
          ),
        ],
      ),
      TeacherRequestStep.otp => TeacherRequestOtpPanel(
        formKey: _otpFormKey,
        email: state.challenge?.email ?? _emailController.text.trim(),
        controller: _otpController,
        isLoading: state.isLoading,
        otpRemainingSeconds: state.otpRemainingSeconds,
        resendRemainingSeconds: state.resendRemainingSeconds,
        onVerify: () {
          if (!RegExp(r'^\d{6}$').hasMatch(_otpController.text)) return;
          cubit.verifyOtp(_otpController.text);
        },
        onResend: () {
          _otpController.clear();
          cubit.resendOtp();
        },
        onBack: () {
          _otpController.clear();
          cubit.returnToApplication();
        },
      ),
      TeacherRequestStep.credential => state.credential == null
          ? const SizedBox.shrink()
          : TeacherRequestCredentialPanel(
              credential: state.credential!,
              status: state.status,
              isCheckingStatus:
                  state.operation == TeacherRequestOperation.status,
              remainingSeconds: state.qrRemainingSeconds,
              onRefreshStatus: cubit.refreshStatus,
              onBackToLogin: () => _returnToLogin(context),
            ),
    };
  }

  void _returnToLogin(BuildContext context) {
    context.go(
      Uri(
        path: AppRouter.kLogin,
        queryParameters: {'pendingQr': DateTime.now().microsecondsSinceEpoch.toString()},
      ).toString(),
    );
  }

  Widget _pendingQrAction(BuildContext context) =>
      FutureBuilder<Map<String, String>?>(
        future: _pendingQrFuture,
        builder: (context, snapshot) {
          if (snapshot.data == null) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: PendingTeacherQrBanner(
              onOpen: () => context
                  .read<TeacherRequestCubit>()
                  .restorePendingActivationQr(),
              onDismiss: () => _dismissPendingQr(context),
            ),
          );
        },
      );
}
