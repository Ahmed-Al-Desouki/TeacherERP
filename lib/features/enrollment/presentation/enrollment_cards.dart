import 'package:flutter/material.dart';

import '../../../core/utils/app_formatters.dart';
import '../../../core/widgets/app_approval_card.dart';
import '../../../core/theme/app_semantic_colors.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/enrollment_models.dart';

class StaffEnrollmentRequestCard extends StatelessWidget {
  const StaffEnrollmentRequestCard({
    super.key,
    required this.request,
    required this.isBusy,
    required this.onApprove,
    required this.onReject,
    required this.onSwipe,
  });

  final StaffEnrollmentRequest request;
  final bool isBusy;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final Future<bool> Function(DismissDirection) onSwipe;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final subtitle = [
      enrollmentRequestTypeLabel(strings, request.type),
      '${strings.enrollmentTargetGroup}: ${request.groupName}',
      if (request.type == EnrollmentRequestType.transfer &&
          request.currentGroupName != null)
        '${strings.enrollmentCurrentGroup}: ${request.currentGroupName}',
    ].join('\n');
    final timestamp = AppFormatters.dateTime(
      request.requestedAtUtc.toLocal(),
      locale: Localizations.localeOf(context),
    );

    if (request.isPending) {
      final semantic = Theme.of(context).extension<AppSemanticColors>()!;
      return Dismissible(
        key: ValueKey(request.id),
        direction: isBusy ? DismissDirection.none : DismissDirection.horizontal,
        background: _EnrollmentSwipeBackground(
          label: strings.enrollmentApprove,
          icon: Icons.check_circle_outline_rounded,
          color: semantic.success,
          alignment: AlignmentDirectional.centerStart,
        ),
        secondaryBackground: _EnrollmentSwipeBackground(
          label: strings.enrollmentReject,
          icon: Icons.cancel_outlined,
          color: Theme.of(context).colorScheme.error,
          alignment: AlignmentDirectional.centerEnd,
        ),
        confirmDismiss: onSwipe,
        onDismissed: (_) {},
        child: IgnorePointer(
          ignoring: isBusy,
          child: Opacity(
            opacity: isBusy ? .65 : 1,
            child: AppApprovalCard(
              itemKey: ValueKey(request.id),
              title: request.studentName,
              subtitle: subtitle,
              timestamp: '${strings.enrollmentRequestedAt}: $timestamp',
              statusLabel: enrollmentRequestStatusLabel(
                strings,
                EnrollmentRequestStatus.pending,
              ),
              statusTone: StatusBadgeTone.warning,
              approveLabel: strings.enrollmentApprove,
              rejectLabel: strings.enrollmentReject,
              avatarImageUrl: request.imageUrl,
              avatarDisplayName: request.studentName,
              onApprove: onApprove,
              onReject: onReject,
              onSwipe: false,
            ),
          ),
        ),
      );
    }

    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppAvatar(
            semanticLabel: request.studentName,
            imageUrl: request.imageUrl,
            displayName: request.studentName,
            size: 46,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  request.studentName,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 4),
                Text(timestamp, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 8),
          StatusBadge(
            label: enrollmentRequestStatusLabel(strings, request.status),
            tone: enrollmentRequestStatusTone(request.status),
          ),
        ],
      ),
    );
  }
}

class _EnrollmentSwipeBackground extends StatelessWidget {
  const _EnrollmentSwipeBackground({
    required this.label,
    required this.icon,
    required this.color,
    required this.alignment,
  });

  final String label;
  final IconData icon;
  final Color color;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) => Container(
    alignment: alignment,
    padding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: color)),
      ],
    ),
  );
}

class StudentEnrollmentCard extends StatelessWidget {
  const StudentEnrollmentCard({super.key, required this.enrollment});

  final StudentEnrollment enrollment;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(14),
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            Icons.school_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                enrollment.groupName,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 4),
              Text(
                enrollment.teacherName,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (enrollment.subject?.isNotEmpty == true) ...[
                const SizedBox(height: 2),
                Text(
                  enrollment.subject!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

class StudentEnrollmentRequestCard extends StatelessWidget {
  const StudentEnrollmentRequestCard({
    super.key,
    required this.request,
    required this.isBusy,
    required this.onCancel,
  });

  final StudentEnrollmentRequest request;
  final bool isBusy;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  request.groupName,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              StatusBadge(
                label: enrollmentRequestStatusLabel(strings, request.status),
                tone: enrollmentRequestStatusTone(request.status),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            enrollmentRequestTypeLabel(strings, request.type),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 3),
          Text(
            AppFormatters.dateTime(
              request.requestedAtUtc.toLocal(),
              locale: Localizations.localeOf(context),
            ),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          if (request.decisionNote?.trim().isNotEmpty == true) ...[
            const SizedBox(height: 6),
            Text(request.decisionNote!),
          ],
          if (request.isPending) ...[
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: isBusy ? null : onCancel,
                icon: const Icon(Icons.close_rounded),
                label: Text(strings.enrollmentCancelRequest),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

String enrollmentRequestTypeLabel(
  AppLocalizations strings,
  EnrollmentRequestType type,
) => switch (type) {
  EnrollmentRequestType.join => strings.enrollmentRequestTypeJoin,
  EnrollmentRequestType.transfer => strings.enrollmentRequestTypeTransfer,
};

String enrollmentRequestStatusLabel(
  AppLocalizations strings,
  EnrollmentRequestStatus status,
) => switch (status) {
  EnrollmentRequestStatus.pending => strings.enrollmentRequestStatusPending,
  EnrollmentRequestStatus.approved => strings.enrollmentRequestStatusApproved,
  EnrollmentRequestStatus.rejected => strings.enrollmentRequestStatusRejected,
  EnrollmentRequestStatus.cancelled => strings.enrollmentRequestStatusCancelled,
};

StatusBadgeTone enrollmentRequestStatusTone(EnrollmentRequestStatus status) =>
    switch (status) {
      EnrollmentRequestStatus.pending => StatusBadgeTone.warning,
      EnrollmentRequestStatus.approved => StatusBadgeTone.success,
      EnrollmentRequestStatus.rejected => StatusBadgeTone.error,
      EnrollmentRequestStatus.cancelled => StatusBadgeTone.neutral,
    };
