import 'package:flutter/material.dart';

import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../groups_students/domain/groups_students_models.dart';
import '../domain/center_models.dart';

class TeacherDirectoryHeader extends StatelessWidget {
  const TeacherDirectoryHeader({required this.profile, super.key});

  final TeacherDirectoryProfile profile;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppAvatar(
            semanticLabel: profile.name,
            displayName: profile.name,
            imageUrl: profile.profileImageUrl,
            size: 64,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (profile.subject?.isNotEmpty == true) ...[
                  const SizedBox(height: 4),
                  Text(profile.subject!, style: theme.textTheme.bodyMedium),
                ],
                const SizedBox(height: 8),
                _InfoPill(
                  icon: Icons.schedule_rounded,
                  label: '${strings.teacherTimezone}: ${profile.timeZoneId}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TeacherDirectoryCenters extends StatelessWidget {
  const TeacherDirectoryCenters({required this.centers, super.key});

  final List<DirectoryCenterInfo> centers;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.teacherCenters,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        if (centers.isEmpty)
          AppCard(child: Text(strings.teacherCentersEmpty))
        else
          for (final center in centers)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 8),
              child: AppCard(
                padding: const EdgeInsetsDirectional.all(12),
                child: Row(
                  children: [
                    Icon(
                      Icons.apartment_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            center.name,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          if (center.address?.isNotEmpty == true)
                            Text(
                              center.address!,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}

class DirectoryGroupCard extends StatelessWidget {
  const DirectoryGroupCard({
    required this.group,
    required this.centerName,
    super.key,
  });

  final DirectoryGroup group;
  final String? centerName;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.school_outlined, color: theme.colorScheme.primary),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  group.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _InfoPill(
                icon: Icons.menu_book_outlined,
                label: group.grade == null
                    ? group.gradeLevel
                    : _localizedGrade(strings, group.grade!),
              ),
              if (centerName?.isNotEmpty == true)
                _InfoPill(icon: Icons.apartment_outlined, label: centerName!),
              if (group.room?.isNotEmpty == true)
                _InfoPill(
                  icon: Icons.meeting_room_outlined,
                  label: '${strings.teacherGroupRoom}: ${group.room}',
                ),
              if (group.availableSeats != null)
                _InfoPill(
                  icon: Icons.event_seat_outlined,
                  label: strings.teacherGroupAvailableSeats(
                    group.availableSeats!,
                  ),
                ),
            ],
          ),
          if (group.slots.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              strings.teacherSchedule,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            for (final slot in group.slots)
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 5),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        '${_localizedWeekday(strings, slot.day)} · ${_formatMinutes(slot.startMinutes)}',
                      ),
                    ),
                    Text(
                      strings.teacherGroupDuration(slot.durationMinutes),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

String _localizedGrade(AppLocalizations strings, SchoolGrade grade) =>
    '${switch (grade.stage) {
      EducationStage.primary => strings.stagePrimary,
      EducationStage.preparatory => strings.stagePreparatory,
      EducationStage.secondary => strings.stageSecondary,
    }} ${grade.number}';

String _localizedWeekday(AppLocalizations strings, Weekday day) =>
    switch (day) {
      Weekday.sunday => strings.daySunday,
      Weekday.monday => strings.dayMonday,
      Weekday.tuesday => strings.dayTuesday,
      Weekday.wednesday => strings.dayWednesday,
      Weekday.thursday => strings.dayThursday,
      Weekday.friday => strings.dayFriday,
      Weekday.saturday => strings.daySaturday,
    };

String _formatMinutes(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(9, 6, 9, 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: theme.colorScheme.onSecondaryContainer),
          const SizedBox(width: 5),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
