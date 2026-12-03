import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../models/attendance_review.dart';

class AttendanceReviewActions extends StatelessWidget {
  const AttendanceReviewActions({
    required this.review,
    required this.busy,
    required this.onAccept,
    required this.onReject,
    required this.onCollectCash,
    required this.onResolveCompensation,
  });

  final AttendanceReview review;
  final bool busy;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onCollectCash;
  final VoidCallback onResolveCompensation;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final needsGroupChoice =
        review.selectedGroupId == null &&
        review.sessions.length > 1 &&
        !review.accepted &&
        !review.rejected;

    if (review.accepted || review.rejected) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Text(
            review.rejected
                ? strings.attendanceScanRejected
                : review.result == 'PendingCompensation'
                ? strings.attendancePendingCompensation
                : strings.attendanceScanAccepted,
            style: theme.textTheme.bodySmall?.copyWith(
              color: review.rejected
                  ? theme.colorScheme.error
                  : theme.colorScheme.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (review.accepted && review.result == 'PendingCompensation')
            review.compensationResolved
                ? Text(
                    review.compensationApproved == true
                        ? strings.attendanceApproveCompensation
                        : strings.attendanceRejectCompensation,
                  )
                : TextButton.icon(
                    onPressed: busy ? null : onResolveCompensation,
                    icon: const Icon(Icons.rule_folder_outlined),
                    label: Text(strings.attendanceCompensationDecision),
                  ),
        ],
      );
    }

    final payment = review.paymentCoverage;
    final canCollect =
        review.canCollectCash &&
        payment != null &&
        !payment.isCovered &&
        (payment.canCollectPerSession || payment.canCollectMonthlySubscription);

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: busy ? null : onReject,
              style: OutlinedButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
                padding: const EdgeInsets.symmetric(vertical: 9),
              ),
              icon: const Icon(Icons.close_rounded, size: 18),
              label: Text(strings.attendanceRejectScan),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: canCollect
                ? FilledButton.tonalIcon(
                    onPressed: busy ? null : onCollectCash,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                    ),
                    icon: const Icon(Icons.payments_rounded, size: 18),
                    label: Text(
                      review.cashCollected
                          ? strings.attendanceCompleteAttendance
                          : strings.attendanceCollectCash,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                : FilledButton.icon(
                    onPressed: busy || !review.canConfirm || needsGroupChoice
                        ? null
                        : onAccept,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                    ),
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: Text(strings.attendanceConfirmScan),
                  ),
          ),
        ],
      ),
    );
  }
}
