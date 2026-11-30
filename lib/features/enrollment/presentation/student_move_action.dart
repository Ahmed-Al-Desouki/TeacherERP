import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../l10n/app_localizations.dart';
import '../../groups_students/domain/groups_students_models.dart';
import '../../groups_students/presentation/groups_students_cubit.dart';
import 'enrollment_cubit.dart';
import 'enrollment_dialogs.dart';

Future<void> showStudentMoveAction({
  required BuildContext context,
  required EnrollmentCubit enrollmentCubit,
  required String studentId,
  required String sourceGroupId,
  required String sourceGroupName,
}) async {
  final strings = AppLocalizations.of(context)!;
  List<GroupProfile> groups;
  try {
    groups = await enrollmentCubit.loadCompatibleMoveTargets(sourceGroupId);
  } catch (_) {
    if (context.mounted) {
      showAppSnackBar(
        context,
        message: strings.authGenericError,
        type: AppSnackBarType.error,
      );
    }
    return;
  }
  if (!context.mounted) return;
  if (groups.isEmpty) {
    showAppSnackBar(
      context,
      message: strings.enrollmentNoCompatibleGroups,
      type: AppSnackBarType.warning,
    );
    return;
  }

  final target = await showDialog<GroupProfile>(
    context: context,
    builder: (_) => _MoveTargetDialog(groups: groups),
  );
  if (target == null || !context.mounted) return;
  final confirm = await showEnrollmentConfirmation(
    context,
    title: strings.enrollmentMoveStudentTitle,
    body: strings.enrollmentMoveStudentBody(sourceGroupName, target.name),
    confirmLabel: strings.enrollmentConfirmMove,
  );
  if (!confirm || !context.mounted) return;

  final moved = await enrollmentCubit.moveStudent(studentId, target.id);
  if (!context.mounted) return;
  if (!moved) {
    final error = enrollmentCubit.state.actionError;
    if (error != null) {
      showAppSnackBar(context, message: error, type: AppSnackBarType.error);
    }
    return;
  }
  context.read<GroupsStudentsCubit>().loadStudentDetails(studentId);
  showAppSnackBar(
    context,
    message: strings.enrollmentStudentMoved,
    type: AppSnackBarType.success,
  );
}

class _MoveTargetDialog extends StatefulWidget {
  const _MoveTargetDialog({required this.groups});

  final List<GroupProfile> groups;

  @override
  State<_MoveTargetDialog> createState() => _MoveTargetDialogState();
}

class _MoveTargetDialogState extends State<_MoveTargetDialog> {
  String? _selectedGroupId;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.enrollmentMoveChooseGroup),
      content: SizedBox(
        width: 420,
        height: 320,
        child: RadioGroup<String>(
          groupValue: _selectedGroupId,
          onChanged: (value) {
            HapticFeedback.selectionClick();
            setState(() => _selectedGroupId = value);
          },
          child: ListView.builder(
            itemCount: widget.groups.length,
            itemBuilder: (context, index) {
              final group = widget.groups[index];
              return RadioListTile<String>(
                value: group.id,
                title: Text(group.name),
                subtitle: Text(group.grade?.label ?? group.gradeLevel),
              );
            },
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: _selectedGroupId == null
              ? null
              : () => Navigator.of(context).pop(
                  widget.groups.firstWhere(
                    (group) => group.id == _selectedGroupId,
                  ),
                ),
          child: Text(strings.confirm),
        ),
      ],
    );
  }
}
