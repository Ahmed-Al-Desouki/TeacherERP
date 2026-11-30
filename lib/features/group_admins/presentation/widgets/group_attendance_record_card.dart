import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/group_admin_models.dart';

class GroupAttendanceRecordCard extends StatelessWidget {
  const GroupAttendanceRecordCard({super.key, required this.record});

  final GroupAttendanceRecord record;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final recordedAt = DateFormat.yMMMd(
      locale,
    ).add_Hm().format(record.recordedAt.toLocal());
    final (label, tone) = switch (record.status) {
      'Present' => (strings.attendanceStatusPresent, StatusBadgeTone.success),
      'Absent' => (strings.attendanceStatusAbsent, StatusBadgeTone.error),
      'PendingCompensation' => (
        strings.attendanceStatusPendingCompensation,
        StatusBadgeTone.warning,
      ),
      'Rejected' => (strings.attendanceStatusRejected, StatusBadgeTone.neutral),
      _ => (record.status, StatusBadgeTone.neutral),
    };
    final scannedVia = switch (record.scannedVia) {
      'SelfScan' => strings.attendanceMethodSelfScan,
      'AdminScan' => strings.attendanceMethodAdminScan,
      'ManualEntry' => strings.attendanceMethodManual,
      'System' => strings.attendanceMethodSystem,
      _ => record.scannedVia,
    };

    return AppCard(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
      child: Row(
        children: [
          AppAvatar(
            semanticLabel: record.studentName,
            imageUrl: record.profileImageUrl,
            displayName: record.studentName,
            size: 48,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.studentName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '$recordedAt · $scannedVia',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          StatusBadge(label: label, tone: tone),
        ],
      ),
    );
  }
}
