import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/schedule_models.dart';

enum ScheduleSessionAction {
  attendance,
  materials,
  reschedule,
  move,
  cancel,
  restore,
}

class ScheduleSessionCard extends StatelessWidget {
  const ScheduleSessionCard({
    super.key,
    required this.session,
    required this.canMove,
    required this.isBusy,
    required this.onAction,
  });

  final ScheduleSession session;
  final bool canMove;
  final bool isBusy;
  final ValueChanged<ScheduleSessionAction> onAction;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final localStart = session.startTime.toLocal();
    final localEnd = session.endTime.toLocal();
    final locale = Localizations.localeOf(context).toLanguageTag();
    final day = DateFormat.yMMMMEEEEd(locale).format(localStart);
    final start = DateFormat.Hm(locale).format(localStart);
    final end = DateFormat.Hm(locale).format(localEnd);
    final duration = localEnd.difference(localStart).inMinutes;

    return AppCard(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 8, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  session.groupName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              PopupMenuButton<ScheduleSessionAction>(
                tooltip: strings.more,
                enabled: !isBusy,
                onSelected: onAction,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: ScheduleSessionAction.attendance,
                    child: _MenuLabel(
                      icon: Icons.fact_check_outlined,
                      label: strings.attendanceSessionRecords,
                    ),
                  ),
                  if (!session.isCancelled)
                    PopupMenuItem(
                      value: ScheduleSessionAction.materials,
                      child: _MenuLabel(
                        icon: Icons.menu_book_outlined,
                        label: strings.sessionContentTitle,
                      ),
                    ),
                  if (!session.isCancelled) ...[
                    PopupMenuItem(
                      value: ScheduleSessionAction.reschedule,
                      child: _MenuLabel(
                        icon: Icons.edit_calendar_outlined,
                        label: strings.scheduleActionReschedule,
                      ),
                    ),
                    if (canMove)
                      PopupMenuItem(
                        value: ScheduleSessionAction.move,
                        child: _MenuLabel(
                          icon: Icons.drive_file_move_outline,
                          label: strings.scheduleActionMove,
                        ),
                      ),
                    PopupMenuItem(
                      value: ScheduleSessionAction.cancel,
                      child: _MenuLabel(
                        icon: Icons.event_busy_outlined,
                        label: strings.scheduleActionCancel,
                      ),
                    ),
                  ] else
                    PopupMenuItem(
                      value: ScheduleSessionAction.restore,
                      child: _MenuLabel(
                        icon: Icons.restore_rounded,
                        label: strings.scheduleActionRestore,
                      ),
                    ),
                ],
                child: const Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(10, 0, 4, 8),
                  child: Icon(Icons.more_vert_rounded),
                ),
              ),
            ],
          ),
          Text(day, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 9),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _SessionFact(icon: Icons.schedule_rounded, text: '$start – $end'),
              _SessionFact(
                icon: Icons.timelapse_rounded,
                text: strings.scheduleDurationSummary(duration),
              ),
            ],
          ),
          if (session.isCancelled ||
              session.isModified ||
              session.slotId == null) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (session.isCancelled)
                  StatusBadge(
                    label: strings.scheduleSessionCancelledBadge,
                    tone: StatusBadgeTone.error,
                    icon: Icons.event_busy_outlined,
                  )
                else ...[
                  if (session.slotId == null)
                    StatusBadge(
                      label: strings.scheduleSessionExtraBadge,
                      tone: StatusBadgeTone.info,
                      icon: Icons.add_circle_outline_rounded,
                    ),
                  if (session.isModified)
                    StatusBadge(
                      label: strings.scheduleSessionModifiedBadge,
                      tone: StatusBadgeTone.warning,
                      icon: Icons.edit_calendar_outlined,
                    ),
                ],
              ],
            ),
          ],
          if (session.cancelReason?.trim().isNotEmpty == true) ...[
            const SizedBox(height: 8),
            Text(
              '${strings.scheduleSessionCancelledReason}: ${session.cancelReason}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SessionFact extends StatelessWidget {
  const _SessionFact({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 17, color: Theme.of(context).colorScheme.primary),
      const SizedBox(width: 5),
      Text(text, style: Theme.of(context).textTheme.bodySmall),
    ],
  );
}

class _MenuLabel extends StatelessWidget {
  const _MenuLabel({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [Icon(icon), const SizedBox(width: 10), Text(label)],
  );
}
