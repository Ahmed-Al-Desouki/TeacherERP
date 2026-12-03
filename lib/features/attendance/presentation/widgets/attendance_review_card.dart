import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/networking/backend_error_mapper.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../models/attendance_review.dart';
import 'attendance_review_actions.dart';
import 'attendance_review_identity.dart';

class AttendanceReviewCard extends StatelessWidget {
  const AttendanceReviewCard({
    super.key,
    required this.review,
    required this.busy,
    required this.onGroupChanged,
    required this.onAccept,
    required this.onReject,
    required this.onCollectCash,
    required this.onResolveCompensation,
  });

  final AttendanceReview review;
  final bool busy;
  final ValueChanged<String?> onGroupChanged;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onCollectCash;
  final VoidCallback onResolveCompensation;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final sessions = review.sessions;
    final payment = review.paymentCoverage;
    final paymentText = switch (payment?.status) {
      'Free' => strings.attendancePaymentFree,
      'SessionPayment' => strings.attendancePaymentPaid,
      'MonthlySubscription' => strings.attendancePaymentMonthly,
      'WalletCredit' => strings.attendancePaymentWallet,
      'PendingPayment' => strings.attendancePaymentPending,
      'PartialPayment' => strings.attendancePaymentPartial,
      'Compensation' => strings.attendancePaymentCompensation,
      _ => strings.attendancePaymentUnpaid,
    };
    final paymentColor = payment?.isCovered == true
        ? theme.colorScheme.primary
        : payment?.status == 'PendingPayment' ||
              payment?.status == 'PartialPayment'
        ? theme.colorScheme.tertiary
        : theme.colorScheme.error;

    return AppCard(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AttendanceReviewIdentity(review: review),
          if (sessions.length > 1 && !review.accepted && !review.rejected) ...[
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              key: ValueKey(review.selectedGroupId),
              initialValue: review.selectedGroupId,
              isDense: true,
              decoration: InputDecoration(
                labelText: strings.attendanceChooseSession,
                contentPadding: const EdgeInsetsDirectional.fromSTEB(
                  12,
                  10,
                  12,
                  10,
                ),
              ),
              items: [
                for (final session in sessions)
                  DropdownMenuItem<String>(
                    value: session['groupId']?.toString(),
                    child: Text(
                      session['groupName']?.toString() ?? '',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: busy ? null : onGroupChanged,
            ),
          ] else if (review.selectedGroupName != null) ...[
            const SizedBox(height: 7),
            Text(
              '${strings.attendanceChooseSession}: ${review.selectedGroupName}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ],
          if (payment != null && !review.accepted && !review.rejected) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsetsDirectional.fromSTEB(9, 5, 9, 5),
                  decoration: BoxDecoration(
                    color: paymentColor.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        payment.isCovered
                            ? Icons.verified_rounded
                            : Icons.payments_outlined,
                        size: 15,
                        color: paymentColor,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        paymentText,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: paymentColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (!payment.isCovered &&
                          review.canCollectCash &&
                          payment.amountDue > 0) ...[
                        const SizedBox(width: 5),
                        Text(
                          NumberFormat.currency(
                            locale: Localizations.localeOf(context).toString(),
                            name: 'EGP',
                            decimalDigits: 2,
                          ).format(payment.amountDue),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: paymentColor,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (review.consecutiveAbsences case final absences?)
                  Text(
                    strings.attendanceAbsencesCount(absences),
                    style: theme.textTheme.bodySmall,
                  ),
                if (review.hasPendingEnrollmentRequest)
                  Text(
                    strings.attendancePendingJoinExists,
                    style: theme.textTheme.bodySmall,
                  ),
              ],
            ),
          ],
          if (review.isOtherGroupSession) ...[
            const SizedBox(height: 6),
            Text(
              review.hasCompensableSession
                  ? strings.attendanceHasCompensableSession
                  : strings.attendanceWillBeCompensation,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.tertiary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          if (review.errorMessage case final message?) ...[
            const SizedBox(height: 6),
            Text(
              message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ] else if (review.blockReasonCode case final code?
              when !review.accepted && !review.rejected) ...[
            const SizedBox(height: 6),
            Text(
              BackendErrorMapper.map(code, null) ??
                  strings.attendanceNoSessionAvailable,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          AttendanceReviewActions(
            review: review,
            busy: busy,
            onAccept: onAccept,
            onReject: onReject,
            onCollectCash: onCollectCash,
            onResolveCompensation: onResolveCompensation,
          ),
        ],
      ),
    );
  }
}
