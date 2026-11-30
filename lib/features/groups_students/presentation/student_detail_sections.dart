import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import 'groups_students_widgets.dart';

class StudentOverviewCard extends StatelessWidget {
  const StudentOverviewCard({super.key, required this.student});
  final StudentDetails student;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final tone = switch (student.status) {
      StudentMembershipStatus.active => StatusBadgeTone.success,
      StudentMembershipStatus.suspended => StatusBadgeTone.warning,
      StudentMembershipStatus.blacklisted => StatusBadgeTone.error,
    };
    return AppCard(
      child: Column(
        children: [
          AppAvatar(
            semanticLabel: student.name,
            imageUrl: student.imageUrl,
            displayName: student.name,
            size: 88,
          ),
          const SizedBox(height: 12),
          Text(student.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          StatusBadge(
            label: localizedStudentStatus(strings, student.status),
            tone: tone,
          ),
          const SizedBox(height: 12),
          Text(strings.studentAbsenceCount(student.consecutiveAbsences)),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: student.profileCompletionPercentage.clamp(0, 100) / 100,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 6),
          Text(
            strings.studentProfileCompletion(
              student.profileCompletionPercentage,
            ),
          ),
        ],
      ),
    );
  }
}

class StudentContactCard extends StatelessWidget {
  const StudentContactCard({super.key, required this.student});
  final StudentDetails student;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (student.email != null)
            _InfoRow(label: strings.studentEmail, value: student.email!),
          if (student.phoneNumber != null)
            _InfoRow(label: strings.studentPhone, value: student.phoneNumber!),
          if (student.gender != null)
            _InfoRow(
              label: strings.studentGender,
              value: _genderLabel(strings, student.gender!),
            ),
          if (student.dateOfBirth != null)
            _InfoRow(
              label: strings.studentBirthDate,
              value: DateFormat.yMMMd(locale).format(student.dateOfBirth!),
            ),
          if (student.guardianName != null)
            _InfoRow(
              label: strings.studentGuardian,
              value: student.guardianName!,
            ),
          if (student.guardianPhone != null)
            _InfoRow(
              label: strings.studentGuardianPhone,
              value: student.guardianPhone!,
            ),
          if (student.guardianRelation != null)
            _InfoRow(
              label: strings.studentGuardianRelation,
              value: _guardianRelationLabel(strings, student.guardianRelation!),
            ),
        ],
      ),
    );
  }
}

class StudentGroupsCard extends StatelessWidget {
  const StudentGroupsCard({super.key, required this.groups});
  final List<StudentActiveGroup> groups;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            strings.studentActiveGroups,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (groups.isEmpty)
            Text(strings.studentNoGroup)
          else
            for (final group in groups)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.groups_outlined),
                title: Text(group.name),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/workspace/groups/${group.id}'),
              ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(value, textAlign: TextAlign.end)),
      ],
    ),
  );
}

String _genderLabel(AppLocalizations strings, String gender) =>
    switch (gender) {
      'Male' => strings.profileMale,
      'Female' => strings.profileFemale,
      _ => gender,
    };

String _guardianRelationLabel(AppLocalizations strings, String relation) =>
    switch (relation) {
      'Father' => strings.profileRelationFather,
      'Mother' => strings.profileRelationMother,
      'Brother' => strings.profileRelationBrother,
      'Sister' => strings.profileRelationSister,
      'Uncle' => strings.profileRelationUncle,
      'Aunt' => strings.profileRelationAunt,
      'Grandfather' => strings.profileRelationGrandfather,
      'Grandmother' => strings.profileRelationGrandmother,
      'Other' => strings.profileRelationOther,
      _ => relation,
    };
