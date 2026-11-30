import 'package:flutter/material.dart';

import '../../../core/theme/app_gradients.dart';
import '../../../core/utils/app_formatters.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import '../../../features/workspace/domain/workspace_models.dart';

class ActiveSessionHero extends StatelessWidget {
  const ActiveSessionHero({super.key, required this.session});
  final UpcomingSession session;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: AppGradients.workspaceHero,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            const Icon(
              Icons.play_circle_fill_rounded,
              color: Colors.white,
              size: 32,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.groupLiveSession,
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    session.groupName,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
            Text(
              strings.groupSessionUntil(
                AppFormatters.time(session.endTimeUtc, locale: locale),
              ),
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: Colors.white),
              textAlign: TextAlign.end,
            ),
          ],
        ),
      ),
    );
  }
}

class GroupListCard extends StatelessWidget {
  const GroupListCard({
    super.key,
    required this.group,
    required this.centerName,
    required this.onTap,
  });

  final GroupProfile group;
  final String? centerName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  group.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              StatusBadge(
                label: group.isActive
                    ? strings.groupActive
                    : strings.groupArchived,
                tone: group.isActive
                    ? StatusBadgeTone.success
                    : StatusBadgeTone.neutral,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              GroupMetaChip(
                icon: Icons.school_outlined,
                label: group.grade == null
                    ? group.gradeLevel
                    : localizedGrade(strings, group.grade!),
              ),
              GroupMetaChip(
                icon: Icons.apartment_outlined,
                label: centerName ?? strings.groupCenter,
              ),
              if (group.room?.isNotEmpty == true)
                GroupMetaChip(
                  icon: Icons.meeting_room_outlined,
                  label: group.room!,
                ),
              if (group.capacity != null)
                GroupMetaChip(
                  icon: Icons.groups_outlined,
                  label: strings.groupCapacityValue(group.capacity!),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            group.slots
                .map(
                  (slot) =>
                      '${localizedWeekday(strings, slot.day)} ${formatTime(slot.startMinutes)}',
                )
                .join(' · '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class StudentListCard extends StatelessWidget {
  const StudentListCard({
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
            size: 48,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(student.groupName ?? strings.studentNoGroup),
                const SizedBox(height: 4),
                Text(strings.studentAbsenceCount(student.consecutiveAbsences)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          StatusBadge(
            label: localizedStudentStatus(strings, student.status),
            tone: tone,
          ),
        ],
      ),
    );
  }
}

class GroupMetaChip extends StatelessWidget {
  const GroupMetaChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Chip(
    avatar: Icon(icon, size: 16),
    label: Text(label),
    visualDensity: VisualDensity.compact,
  );
}

String localizedStudentStatus(
  AppLocalizations strings,
  StudentMembershipStatus status,
) => switch (status) {
  StudentMembershipStatus.active => strings.studentStatusActive,
  StudentMembershipStatus.suspended => strings.studentStatusSuspended,
  StudentMembershipStatus.blacklisted => strings.studentStatusBlacklisted,
};

String localizedGrade(AppLocalizations strings, SchoolGrade grade) =>
    '${switch (grade.stage) {
      EducationStage.primary => strings.stagePrimary,
      EducationStage.preparatory => strings.stagePreparatory,
      EducationStage.secondary => strings.stageSecondary,
    }} ${grade.number}';

String localizedWeekday(AppLocalizations strings, Weekday day) => switch (day) {
  Weekday.sunday => strings.daySunday,
  Weekday.monday => strings.dayMonday,
  Weekday.tuesday => strings.dayTuesday,
  Weekday.wednesday => strings.dayWednesday,
  Weekday.thursday => strings.dayThursday,
  Weekday.friday => strings.dayFriday,
  Weekday.saturday => strings.daySaturday,
};

String formatTime(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';
