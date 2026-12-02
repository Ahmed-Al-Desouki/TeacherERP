import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import '../../domain/audit_models.dart';

class AuditEntryCard extends StatelessWidget {
  const AuditEntryCard({
    super.key,
    required this.entry,
    required this.actorLabel,
    required this.targetLabel,
    required this.onTap,
  });
  final AuditEntry entry;
  final String actorLabel, targetLabel;
  final VoidCallback onTap;

  IconData get _icon => switch (entry.action) {
    'SessionCancelled' ||
    'SessionRestored' ||
    'SessionBulkCancelled' ||
    'SessionBulkShifted' => Icons.event_note_outlined,
    'CashPaymentCollected' ||
    'OtherPaymentRecorded' ||
    'InstaPayPaymentApproved' ||
    'InstaPayPaymentRejected' ||
    'PlatformCommissionSettled' => Icons.payments_outlined,
    'StudentAutoSuspended' ||
    'StudentUnsuspended' ||
    'StudentReinstatedByCompensation' ||
    'StudentBlacklisted' ||
    'StudentUnblacklisted' => Icons.school_outlined,
    'SessionAttachmentUploaded' ||
    'SessionAttachmentDeleted' => Icons.attach_file_rounded,
    _ => Icons.history_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(_icon, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.action,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    Text(
                      '$actorLabel: ${entry.actorName ?? '—'}',
                      style: theme.textTheme.bodySmall,
                    ),
                    Text(
                      '$targetLabel: ${entry.targetName ?? '—'}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  DateFormat.yMMMd(locale).add_jm().format(entry.createdAt),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
