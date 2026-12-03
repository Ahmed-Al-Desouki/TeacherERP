import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/theme/app_colors.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class WorkspaceSwitcherSheet extends StatelessWidget {
  const WorkspaceSwitcherSheet({
    super.key,
    required this.teachers,
    required this.centers,
    required this.activeTeacherId,
    required this.onTeacherSelected,
    this.showCenters = true,
    this.scrollable = true,
    this.selectionInProgress = false,
  });

  final List<TeacherWorkspace> teachers;
  final List<CenterWorkspace> centers;
  final String? activeTeacherId;
  final ValueChanged<TeacherWorkspace> onTeacherSelected;
  final bool showCenters;
  final bool scrollable;
  final bool selectionInProgress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final content = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionHeader(
            icon: Icons.school_outlined,
            label: l10n.teacherSpaces,
          ),
          const SizedBox(height: 12),
          if (teachers.isEmpty)
            _EmptyNote(message: l10n.noTeacherSpaces)
          else
            for (final teacher in teachers) ...[
              _TeacherCard(
                teacher: teacher,
                isCurrent: teacher.id == activeTeacherId,
                enabled: _isActive(teacher) && !selectionInProgress,
                onTap: () => onTeacherSelected(teacher),
              ),
              const SizedBox(height: 10),
            ],
          if (showCenters) ...[
            const SizedBox(height: 14),
            _SectionHeader(
              icon: Icons.apartment_outlined,
              label: l10n.centersSection,
            ),
            const SizedBox(height: 12),
            if (centers.isEmpty)
              _EmptyNote(message: l10n.noCenters)
            else
              for (final center in centers) ...[
                _CenterCard(
                  center: center,
                  onTap: () => _showCenterDetails(context, center),
                ),
                const SizedBox(height: 10),
              ],
          ],
        ],
      ),
    );
    return SafeArea(
      child: scrollable ? SingleChildScrollView(child: content) : content,
    );
  }

  void _showCenterDetails(BuildContext context, CenterWorkspace center) {
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.centerDetails),
        content: Text(
          [
            center.name,
            if (center.address != null) center.address!,
            '${center.geofenceRadiusMeters} m',
          ].join('\n'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(MaterialLocalizations.of(context).closeButtonLabel),
          ),
        ],
      ),
    );
  }

  bool _isActive(TeacherWorkspace teacher) =>
      teacher.membershipStatus.toLowerCase() == 'active' &&
      teacher.status.toLowerCase() == 'active';
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        _IconBadge(icon: icon, color: theme.colorScheme.primary, size: 36),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _TeacherCard extends StatelessWidget {
  const _TeacherCard({
    required this.teacher,
    required this.isCurrent,
    required this.enabled,
    required this.onTap,
  });

  final TeacherWorkspace teacher;
  final bool isCurrent;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final sameStatus =
        teacher.membershipStatus.toLowerCase() == teacher.status.toLowerCase();
    return Semantics(
      button: true,
      enabled: enabled,
      selected: isCurrent,
      label: teacher.name,
      child: Opacity(
        opacity: enabled ? 1 : .62,
        child: Material(
          color: theme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(
              color: isCurrent
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outlineVariant,
              width: isCurrent ? 1.6 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onTap : null,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  _IconBadge(
                    icon: Icons.school_outlined,
                    color: theme.colorScheme.primary,
                    size: 46,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          teacher.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            _Pill(
                              label: _roleLabel(l10n, teacher.role),
                              icon: Icons.person_outline,
                              color: theme.colorScheme.primary,
                            ),
                            _Pill(
                              label: _statusLabel(l10n, teacher.status),
                              icon: _statusIcon(teacher.status),
                              color: _statusColor(teacher.status),
                            ),
                            if (!sameStatus)
                              _Pill(
                                label: _statusLabel(
                                  l10n,
                                  teacher.membershipStatus,
                                ),
                                icon: _statusIcon(teacher.membershipStatus),
                                color: _statusColor(teacher.membershipStatus),
                              ),
                            if (isCurrent)
                              _Pill(
                                label: l10n.activeWorkspace,
                                icon: Icons.check_circle_outline,
                                color: AppColors.successAccent,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    !enabled
                        ? Icons.lock_outline
                        : isCurrent
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: isCurrent
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _roleLabel(AppLocalizations l10n, String role) =>
      switch (role.toLowerCase()) {
        'owner' => l10n.ownerRole,
        'assistant' => l10n.assistantRole,
        'student' => l10n.studentRole,
        _ => role,
      };

  String _statusLabel(AppLocalizations l10n, String status) =>
      status.toLowerCase() == 'active'
      ? l10n.activeStatus
      : l10n.suspendedStatus;

  IconData _statusIcon(String status) => status.toLowerCase() == 'active'
      ? Icons.check_circle_outline
      : Icons.pause_circle_outline;

  Color _statusColor(String status) => status.toLowerCase() == 'active'
      ? AppColors.successAccent
      : AppColors.warningAccent;
}

class _CenterCard extends StatelessWidget {
  const _CenterCard({required this.center, required this.onTap});
  final CenterWorkspace center;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final address = center.address;
    return Material(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _IconBadge(
                icon: Icons.apartment_outlined,
                color: theme.colorScheme.secondary,
                size: 46,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      center.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (address != null && address.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        address,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        if (center.isOwner)
                          _Pill(
                            label: l10n.ownerRole,
                            icon: Icons.verified_outlined,
                            color: AppColors.successAccent,
                          ),
                        _Pill(
                          label: '${center.geofenceRadiusMeters} m',
                          icon: Icons.radar_outlined,
                          color: theme.colorScheme.secondary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.info_outline,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({
    required this.icon,
    required this.color,
    required this.size,
  });
  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(size * .3),
    ),
    child: Icon(icon, color: color, size: size * .52),
  );
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.icon, required this.color});
  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: color.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(999),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _EmptyNote extends StatelessWidget {
  const _EmptyNote({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(
      message,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  );
}
