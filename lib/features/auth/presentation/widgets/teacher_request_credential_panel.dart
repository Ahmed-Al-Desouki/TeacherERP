import 'package:flutter/material.dart';

import '../../../../core/theme/app_semantic_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_qr_code.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/teacher_access_request.dart';

class TeacherRequestCredentialPanel extends StatelessWidget {
  const TeacherRequestCredentialPanel({
    super.key,
    required this.credential,
    required this.status,
    required this.isCheckingStatus,
    required this.remainingSeconds,
    required this.onRefreshStatus,
    required this.onBackToLogin,
  });

  final TeacherRequestCredential credential;
  final TeacherRequestStatus? status;
  final bool isCheckingStatus;
  final int remainingSeconds;
  final VoidCallback onRefreshStatus;
  final VoidCallback onBackToLogin;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final terminal =
        status != null && status!.status != TeacherAccessRequestStatus.pending;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          strings.teacherRequestQrSubtitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 18),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: terminal || remainingSeconds <= 0
              ? _QrExpiredCard(key: const ValueKey('expired'))
              : AppQrCode(
                  key: const ValueKey('qr'),
                  data: credential.token,
                  label: strings.teacherRequestQrSubtitle,
                  fileName: 'teacher-access-request-qr',
                  size: 220,
                ),
        ),
        const SizedBox(height: 12),
        if (!terminal && remainingSeconds > 0)
          Text(
            '${strings.teacherRequestQrExpires} ${_formatTime(remainingSeconds)}',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        const SizedBox(height: 16),
        _RequestStatusCard(status: status, isChecking: isCheckingStatus),
        if (status?.status == TeacherAccessRequestStatus.rejected &&
            status?.decisionNote?.trim().isNotEmpty == true) ...[
          const SizedBox(height: 12),
          _DecisionNote(note: status!.decisionNote!),
        ],
        const SizedBox(height: 18),
        if (!terminal && remainingSeconds > 0)
          AppButton(
            label: strings.teacherRequestRefreshStatus,
            variant: AppButtonVariant.secondary,
            icon: Icons.refresh_rounded,
            isExpanded: true,
            isLoading: isCheckingStatus,
            onPressed: isCheckingStatus ? null : onRefreshStatus,
          ),
        AppButton(
          label: 'العودة لتسجيل الدخول',
          variant: !terminal && remainingSeconds > 0
              ? AppButtonVariant.secondary
              : AppButtonVariant.primaryGradient,
          isExpanded: true,
          onPressed: onBackToLogin,
        ),
      ],
    );
  }

  String _formatTime(int value) {
    final minutes = (value ~/ 60).toString().padLeft(2, '0');
    final seconds = (value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class _RequestStatusCard extends StatelessWidget {
  const _RequestStatusCard({this.status, required this.isChecking});

  final TeacherRequestStatus? status;
  final bool isChecking;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final semantic = Theme.of(context).extension<AppSemanticColors>();
    final (label, color, container, icon) = switch (status?.status) {
      TeacherAccessRequestStatus.pending => (
        strings.teacherRequestStatusPending,
        semantic?.warning ?? scheme.secondary,
        semantic?.warningContainer ?? scheme.secondaryContainer,
        Icons.hourglass_top_rounded,
      ),
      TeacherAccessRequestStatus.approved => (
        strings.teacherRequestStatusApproved,
        semantic?.success ?? scheme.primary,
        semantic?.successContainer ?? scheme.primaryContainer,
        Icons.verified_rounded,
      ),
      TeacherAccessRequestStatus.rejected => (
        strings.teacherRequestStatusRejected,
        scheme.error,
        scheme.errorContainer,
        Icons.cancel_outlined,
      ),
      TeacherAccessRequestStatus.expired => (
        strings.teacherRequestStatusExpired,
        scheme.onSurfaceVariant,
        scheme.surfaceContainerHighest,
        Icons.timer_off_outlined,
      ),
      null => (
        isChecking
            ? strings.teacherRequestCheckingStatus
            : strings.teacherRequestStatusUnknown,
        scheme.onSurfaceVariant,
        scheme.surfaceContainerHighest,
        Icons.info_outline_rounded,
      ),
    };
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsetsDirectional.all(13),
      decoration: BoxDecoration(
        color: container.withValues(alpha: 0.58),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (isChecking)
            SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(strokeWidth: 2, color: color),
            ),
        ],
      ),
    );
  }
}

class _DecisionNote extends StatelessWidget {
  const _DecisionNote({required this.note});

  final String note;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.teacherRequestDecisionNote,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 4),
          Text(note, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _QrExpiredCard extends StatelessWidget {
  const _QrExpiredCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      height: 220,
      width: 220,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Icon(Icons.qr_code_2_rounded, size: 74, color: scheme.outline),
    );
  }
}
