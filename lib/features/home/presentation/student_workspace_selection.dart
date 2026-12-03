import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_switcher_sheet.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class StudentWorkspaceSelection extends StatelessWidget {
  const StudentWorkspaceSelection({
    super.key,
    required this.teachers,
    required this.isSelecting,
    required this.onSelected,
  });

  final List<TeacherWorkspace> teachers;
  final bool isSelecting;
  final ValueChanged<TeacherWorkspace> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      top: true,
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 18, 18, 14),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, colors.secondary],
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colors.onPrimary.withValues(alpha: .14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.school_outlined,
                        color: colors.onPrimary,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.teacherSpaces,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: colors.onPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.workspaceSelectBeforeDashboard,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: colors.onPrimary.withValues(
                                    alpha: .88,
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isSelecting) const LinearProgressIndicator(minHeight: 2),
          WorkspaceSwitcherSheet(
            teachers: teachers,
            centers: const [],
            activeTeacherId: null,
            onTeacherSelected: onSelected,
            showCenters: false,
            scrollable: false,
            selectionInProgress: isSelecting,
          ),
        ],
      ),
    );
  }
}
