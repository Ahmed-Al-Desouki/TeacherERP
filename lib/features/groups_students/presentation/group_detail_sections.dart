import 'package:flutter/material.dart';
import '../../../core/di/service_locator.dart';
import '../../../core/theme/app_gradients.dart';
import '../../../core/utils/app_formatters.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_link.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../features/workspace/domain/workspace_models.dart';
import '../../../features/workspace/domain/workspace_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import 'groups_students_widgets.dart';

class GroupSummaryCard extends StatefulWidget {
  const GroupSummaryCard({super.key, required this.group});
  final GroupProfile group;

  @override
  State<GroupSummaryCard> createState() => _GroupSummaryCardState();
}

class _HeroFact extends StatelessWidget {
  const _HeroFact({required this.icon, required this.value});
  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 18, color: Colors.white70),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.white),
        ),
      ),
    ],
  );
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 12, 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: scheme.primary),
          const SizedBox(width: 6),
          Flexible(child: Text(text, maxLines: 2)),
        ],
      ),
    );
  }
}

class _PriceFact extends StatelessWidget {
  const _PriceFact({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: 3),
      Text(value, style: Theme.of(context).textTheme.titleMedium),
    ],
  );
}

class _ScheduleSlotTile extends StatelessWidget {
  const _ScheduleSlotTile({required this.slot});
  final GroupSlot slot;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 14, 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(Icons.event_available_outlined, color: scheme.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizedWeekday(strings, slot.day),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatTime(slot.startMinutes)} · ${slot.durationMinutes} ${strings.groupSlotDuration}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupSummaryCardState extends State<GroupSummaryCard> {
  late Future<List<CenterWorkspace>> _centersFuture;

  @override
  void initState() {
    super.initState();
    _centersFuture = getIt<WorkspaceRepository>().loadCenters();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: AppGradients.royalHero,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.group.name,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusBadge(
                    label: widget.group.isActive
                        ? strings.groupActive
                        : strings.groupArchived,
                    tone: widget.group.isActive
                        ? StatusBadgeTone.success
                        : StatusBadgeTone.neutral,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                widget.group.grade == null
                    ? widget.group.gradeLevel
                    : localizedGrade(strings, widget.group.grade!),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              FutureBuilder<List<CenterWorkspace>>(
                future: _centersFuture,
                builder: (context, snapshot) {
                  final center = snapshot.data
                      ?.where((item) => item.id == widget.group.centerId)
                      .firstOrNull;
                  return _HeroFact(
                    icon: Icons.apartment_rounded,
                    value: center?.name ?? widget.group.centerId,
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(strings.groupDetails, style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (widget.group.room?.isNotEmpty == true)
                    _InfoPill(
                      icon: Icons.meeting_room_outlined,
                      text: '${strings.groupRoom}: ${widget.group.room}',
                    ),
                  if (widget.group.capacity != null)
                    _InfoPill(
                      icon: Icons.groups_2_outlined,
                      text: strings.groupCapacityValue(widget.group.capacity!),
                    ),
                ],
              ),
              if (widget.group.perSessionPrice != null ||
                  widget.group.monthlyPrice != null) ...[
                const SizedBox(height: 14),
                const Divider(height: 1),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 20,
                  runSpacing: 12,
                  children: [
                    if (widget.group.perSessionPrice != null)
                      _PriceFact(
                        label: strings.groupPerSessionPrice,
                        value: AppFormatters.currency(
                          widget.group.perSessionPrice!,
                          locale: Localizations.localeOf(context),
                        ),
                      ),
                    if (widget.group.monthlyPrice != null)
                      _PriceFact(
                        label: strings.groupMonthlyPrice,
                        value: AppFormatters.currency(
                          widget.group.monthlyPrice!,
                          locale: Localizations.localeOf(context),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        if (widget.group.whatsAppGroupLink != null) ...[
          const SizedBox(height: 12),
          AppLink(
            label: strings.groupWhatsApp,
            url: widget.group.whatsAppGroupLink!,
          ),
        ],
      ],
    );
  }
}

class GroupScheduleCard extends StatelessWidget {
  const GroupScheduleCard({super.key, required this.group});
  final GroupProfile group;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            strings.groupSchedule,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          if (group.slots.isEmpty)
            Text(
              strings.groupNoSchedule,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            )
          else
            for (var index = 0; index < group.slots.length; index++) ...[
              if (index > 0) const SizedBox(height: 8),
              _ScheduleSlotTile(slot: group.slots[index]),
            ],
        ],
      ),
    );
  }
}

class GroupStudentRow extends StatelessWidget {
  const GroupStudentRow({
    super.key,
    required this.student,
    required this.onTap,
  });
  final StudentProfile student;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final tone = switch (student.status) {
      StudentMembershipStatus.active => StatusBadgeTone.success,
      StudentMembershipStatus.suspended => StatusBadgeTone.warning,
      StudentMembershipStatus.blacklisted => StatusBadgeTone.error,
    };
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          AppAvatar(
            semanticLabel: student.name,
            imageUrl: student.imageUrl,
            displayName: student.name,
            size: 46,
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 5),
                StatusBadge(
                  label: localizedStudentStatus(strings, student.status),
                  tone: tone,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(
                Icons.event_busy_outlined,
                size: 18,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 3),
              Text(
                strings.studentAbsenceCount(student.consecutiveAbsences),
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}

class GroupMenuItem extends StatelessWidget {
  const GroupMenuItem({super.key, required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) =>
      Row(children: [Icon(icon), const SizedBox(width: 10), Text(label)]);
}
