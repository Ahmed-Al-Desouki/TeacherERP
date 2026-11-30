import 'package:flutter/material.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../l10n/app_localizations.dart';
import '../../groups_students/domain/groups_students_models.dart';
import '../domain/schedule_models.dart';
import 'schedule_bulk_dialog.dart';
import 'schedule_cancel_dialog.dart';
import 'schedule_cubit.dart';
import 'schedule_session_card.dart';
import 'schedule_session_editor_dialog.dart';
import 'schedule_state.dart';

Future<void> handleScheduleSessionAction({
  required BuildContext context,
  required ScheduleCubit cubit,
  required ScheduleSession session,
  required ScheduleSessionAction action,
  required List<GroupProfile> groups,
}) async {
  switch (action) {
    case ScheduleSessionAction.attendance:
      return;
    case ScheduleSessionAction.materials:
      return;
    case ScheduleSessionAction.reschedule:
      final input = await showScheduleSessionEditorDialog(
        context: context,
        mode: ScheduleSessionEditorMode.reschedule,
        groups: groups,
        session: session,
      );
      if (input == null || !context.mounted) return;
      await _runScheduleMutation(
        context,
        cubit,
        successMessage: AppLocalizations.of(context)!.scheduleRescheduleSuccess,
        request: (confirm) => cubit.rescheduleSession(
          sessionId: session.id,
          newStartTime: input.startTime,
          durationMinutes: input.durationMinutes,
          confirmRoomConflicts: confirm,
        ),
      );
    case ScheduleSessionAction.move:
      final input = await showScheduleSessionEditorDialog(
        context: context,
        mode: ScheduleSessionEditorMode.move,
        groups: groups,
        session: session,
      );
      if (input == null || input.groupId == null || !context.mounted) return;
      await _runScheduleMutation(
        context,
        cubit,
        successMessage: AppLocalizations.of(context)!.scheduleMoveSuccess,
        request: (confirm) => cubit.moveSession(
          sessionId: session.id,
          targetGroupId: input.groupId!,
          newStartTime: input.startTime,
          durationMinutes: input.durationMinutes,
          confirmRoomConflicts: confirm,
        ),
      );
    case ScheduleSessionAction.cancel:
      final reason = await showScheduleCancelDialog(context);
      if (reason == null || !context.mounted) return;
      await _runScheduleMutation(
        context,
        cubit,
        successMessage: AppLocalizations.of(context)!.scheduleCancelSuccess,
        request: (_) =>
            cubit.cancelSession(sessionId: session.id, reason: reason),
      );
    case ScheduleSessionAction.restore:
      final strings = AppLocalizations.of(context)!;
      final confirm = await _confirm(
        context,
        title: strings.scheduleConfirmRestoreTitle,
        body: strings.scheduleConfirmRestoreBody,
        confirmLabel: strings.scheduleActionRestore,
      );
      if (!confirm || !context.mounted) return;
      await _runScheduleMutation(
        context,
        cubit,
        successMessage: strings.scheduleRestoreSuccess,
        request: (allowConflict) => cubit.restoreSession(
          sessionId: session.id,
          confirmRoomConflicts: allowConflict,
        ),
      );
  }
}

Future<void> showScheduleAddSession({
  required BuildContext context,
  required ScheduleCubit cubit,
  required List<GroupProfile> groups,
}) async {
  final input = await showScheduleSessionEditorDialog(
    context: context,
    mode: ScheduleSessionEditorMode.add,
    groups: groups,
  );
  if (input == null || input.groupId == null || !context.mounted) return;
  await _runScheduleMutation(
    context,
    cubit,
    successMessage: AppLocalizations.of(context)!.scheduleAddSuccess,
    request: (confirm) => cubit.addExtraSession(
      groupId: input.groupId!,
      startTime: input.startTime,
      durationMinutes: input.durationMinutes!,
      confirmRoomConflicts: confirm,
    ),
  );
}

Future<void> showScheduleBulkActions({
  required BuildContext context,
  required ScheduleCubit cubit,
  required ScheduleState state,
  required List<GroupProfile> groups,
}) async {
  final strings = AppLocalizations.of(context)!;
  final mode = await showModalBottomSheet<ScheduleBulkMode>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.event_busy_outlined),
            title: Text(strings.scheduleBulkCancel),
            onTap: () => Navigator.pop(sheetContext, ScheduleBulkMode.cancel),
          ),
          ListTile(
            leading: const Icon(Icons.swap_vert_rounded),
            title: Text(strings.scheduleBulkShift),
            onTap: () => Navigator.pop(sheetContext, ScheduleBulkMode.shift),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
  if (mode == null || !context.mounted) return;
  final input = await showScheduleBulkDialog(
    context: context,
    mode: mode,
    state: state,
    groups: groups,
  );
  if (input == null || !context.mounted) return;

  final isCancel = mode == ScheduleBulkMode.cancel;
  final confirmed = await _confirm(
    context,
    title: isCancel
        ? strings.scheduleConfirmBulkCancelTitle
        : strings.scheduleConfirmBulkShiftTitle,
    body: isCancel
        ? strings.scheduleConfirmBulkCancelBody
        : strings.scheduleConfirmBulkShiftBody,
    confirmLabel: strings.confirm,
  );
  if (!confirmed || !context.mounted) return;

  final success = await _runScheduleMutation(
    context,
    cubit,
    showSuccess: false,
    canRetryRoomConflict: !isCancel,
    request: (confirmConflict) => isCancel
        ? cubit.bulkCancelSessions(
            from: input.from,
            to: input.to,
            groupIds: input.groupIds,
            reason: input.reason,
          )
        : cubit.bulkShiftSessions(
            from: input.from,
            to: input.to,
            groupIds: input.groupIds,
            shiftMinutes: input.shiftMinutes!,
            confirmRoomConflicts: confirmConflict,
          ),
  );
  if (!context.mounted) return;
  if (success) {
    final result = cubit.state.bulkResult;
    showAppSnackBar(
      context,
      message: result == null
          ? strings.scheduleBulkSuccess
          : strings.scheduleBulkResult(result.affected, result.skipped),
      type: AppSnackBarType.success,
    );
  }
}

Future<bool> _runScheduleMutation(
  BuildContext context,
  ScheduleCubit cubit, {
  required Future<bool> Function(bool confirmRoomConflict) request,
  String? successMessage,
  bool showSuccess = true,
  bool canRetryRoomConflict = true,
}) async {
  final strings = AppLocalizations.of(context)!;
  var success = await request(false);
  if (!success &&
      canRetryRoomConflict &&
      cubit.state.actionErrorCode == ScheduleCubit.roomConflictErrorCode &&
      context.mounted) {
    final acceptConflict = await _confirm(
      context,
      title: strings.groupRoomConflict,
      body: strings.scheduleRoomConflictBody,
      confirmLabel: strings.groupRoomConflictConfirm,
    );
    if (acceptConflict && context.mounted) success = await request(true);
  }
  if (!context.mounted) return success;
  if (success) {
    if (showSuccess && successMessage != null) {
      showAppSnackBar(
        context,
        message: successMessage,
        type: AppSnackBarType.success,
      );
    }
  } else if (cubit.state.actionError != null) {
    showAppSnackBar(
      context,
      message: cubit.state.actionError!,
      type: AppSnackBarType.error,
    );
  }
  return success;
}

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(AppLocalizations.of(dialogContext)!.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    ) ??
    false;
