import 'package:flutter/material.dart';

import '../../../../core/widgets/app_avatar.dart';
import '../../../../l10n/app_localizations.dart';
import '../models/attendance_review.dart';

class AttendanceReviewIdentity extends StatelessWidget {
  const AttendanceReviewIdentity({required this.review});

  final AttendanceReview review;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final membershipText = switch (review.membershipStatus) {
      'Active' => strings.studentStatusActive,
      'Suspended' => strings.studentStatusSuspended,
      'Blacklisted' => strings.studentStatusBlacklisted,
      _ => strings.attendanceStudentWalkIn,
    };

    return Row(
      children: [
        AppAvatar(
          semanticLabel: review.studentName ?? strings.students,
          imageUrl: review.profileImageUrl,
          displayName: review.studentName,
          size: 42,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                review.studentName ?? strings.students,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                review.selectedGroupName ??
                    review.currentGroupName ??
                    membershipText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Icon(
          review.accepted
              ? Icons.check_circle_rounded
              : review.rejected
              ? Icons.cancel_rounded
              : Icons.qr_code_scanner_rounded,
          color: review.accepted
              ? theme.colorScheme.primary
              : review.rejected
              ? theme.colorScheme.error
              : theme.colorScheme.tertiary,
        ),
      ],
    );
  }
}
