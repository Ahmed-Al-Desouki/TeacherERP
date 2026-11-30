import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/utils/session_manager.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import 'groups_students_cubit.dart';

class StudentStatusActions extends StatelessWidget {
  const StudentStatusActions({
    super.key,
    required this.student,
    required this.studentId,
  });

  final StudentDetails student;
  final String studentId;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final session = getIt<SessionManager>();
    final owner = session.isTenantOwner;
    final canUnsuspend = session.isTenantStaff || owner;
    final label = switch (student.status) {
      StudentMembershipStatus.active when owner => strings.studentBlacklist,
      StudentMembershipStatus.suspended when canUnsuspend =>
        strings.studentUnsuspend,
      StudentMembershipStatus.blacklisted when owner =>
        strings.studentUnblacklist,
      _ => null,
    };
    if (label == null) return const SizedBox.shrink();
    return BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.errorMessage != null &&
              state.actionStatus == FeatureActionStatus.failure) ...[
            AppCard(
              child: Text(
                state.errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
            const SizedBox(height: 8),
          ],
          AppButton(
            label: label,
            icon: student.status == StudentMembershipStatus.active
                ? Icons.block_outlined
                : Icons.check_circle_outline,
            variant: student.status == StudentMembershipStatus.active
                ? AppButtonVariant.destructive
                : AppButtonVariant.secondary,
            isExpanded: true,
            isLoading: state.actionStatus == FeatureActionStatus.saving,
            onPressed: state.actionStatus == FeatureActionStatus.saving
                ? null
                : () => _changeStatus(context),
          ),
        ],
      ),
    );
  }

  Future<void> _changeStatus(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    final reason = await showDialog<String>(
      context: context,
      builder: (context) => _StudentReasonDialog(
        title: strings.studentReasonTitle,
        cancelLabel: strings.cancel,
        confirmLabel: strings.confirm,
        onSubmit: (value) => Navigator.pop(context, value),
      ),
    );
    if (reason == null || !context.mounted) return;
    if (reason.isEmpty) {
      showAppSnackBar(
        context,
        message: strings.studentReasonRequired,
        type: AppSnackBarType.warning,
      );
      return;
    }
    if (reason.length > 500) {
      showAppSnackBar(
        context,
        message: strings.studentReasonLimit,
        type: AppSnackBarType.warning,
      );
      return;
    }
    final cubit = context.read<GroupsStudentsCubit>();
    final changed = await cubit.changeStudentStatus(
      studentId,
      student.status,
      reason,
    );
    if (!context.mounted || !changed) return;
    await cubit.loadStudentDetails(studentId);
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      message: strings.studentStatusUpdated,
      type: AppSnackBarType.success,
    );
  }
}

class _StudentReasonDialog extends StatefulWidget {
  const _StudentReasonDialog({
    required this.title,
    required this.cancelLabel,
    required this.confirmLabel,
    required this.onSubmit,
  });

  final String title;
  final String cancelLabel;
  final String confirmLabel;
  final ValueChanged<String> onSubmit;

  @override
  State<_StudentReasonDialog> createState() => _StudentReasonDialogState();
}

class _StudentReasonDialogState extends State<_StudentReasonDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: AppTextField(
      controller: _controller,
      label: widget.title,
      maxLength: 500,
      maxLines: 3,
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(widget.cancelLabel),
      ),
      FilledButton(
        onPressed: () => widget.onSubmit(_controller.text.trim()),
        child: Text(widget.confirmLabel),
      ),
    ],
  );
}
