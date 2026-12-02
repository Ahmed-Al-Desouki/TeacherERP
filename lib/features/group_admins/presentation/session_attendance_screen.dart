import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../features/groups_students/domain/groups_students_models.dart';
import '../../../features/groups_students/presentation/groups_students_cubit.dart';
import '../../../l10n/app_localizations.dart';
import 'group_admin_cubit.dart';
import 'widgets/group_attendance_record_card.dart';

class SessionAttendanceScreen extends StatelessWidget {
  const SessionAttendanceScreen({
    super.key,
    required this.sessionId,
    this.groupName,
    this.groupId,
    this.sessionEndTime,
    this.isCancelled = false,
  });

  final String sessionId;
  final String? groupName;
  final String? groupId;
  final DateTime? sessionEndTime;
  final bool isCancelled;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.attendanceSessionRecords),
      ),
      floatingActionButton: groupId == null || isCancelled
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _recordManually(context),
              icon: const Icon(Icons.person_add_alt_1_rounded),
              label: Text(strings.attendanceManualEntry),
            ),
      body: BlocBuilder<GroupAdminCubit, GroupAdminState>(
        builder: (context, state) {
          final page = state.sessionAttendance;
          if (page == null &&
              state.sessionAttendanceStatus == GroupAdminLoadStatus.loading) {
            return const AppLoadingState();
          }
          if (page == null &&
              state.sessionAttendanceStatus == GroupAdminLoadStatus.failure) {
            return AppErrorState(
              message: state.sessionAttendanceError ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: () => context
                  .read<GroupAdminCubit>()
                  .loadSessionAttendance(sessionId),
            );
          }
          final cubit = context.read<GroupAdminCubit>();
          if (page == null || page.items.isEmpty) {
            return RefreshIndicator(
              onRefresh: () => cubit.loadSessionAttendance(sessionId),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * .62,
                    child: AppEmptyState(
                      title: strings.attendanceSessionRecordsEmpty,
                      description: groupName,
                      icon: Icons.fact_check_outlined,
                    ),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () => cubit.loadSessionAttendance(sessionId),
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 96),
              itemCount: page.items.length + (page.hasMore ? 1 : 0),
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                if (index == page.items.length) {
                  return Center(
                    child: TextButton.icon(
                      onPressed:
                          state.sessionAttendanceStatus ==
                              GroupAdminLoadStatus.loading
                          ? null
                          : () => cubit.loadSessionAttendance(
                              sessionId,
                              append: true,
                            ),
                      icon: const Icon(Icons.expand_more_rounded),
                      label: Text(strings.scheduleLoadMore),
                    ),
                  );
                }
                return GroupAttendanceRecordCard(record: page.items[index]);
              },
            ),
          );
        },
      ),
    );
  }

  Future<void> _recordManually(BuildContext context) async {
    final studentsCubit = context.read<GroupsStudentsCubit>();
    final student = await showModalBottomSheet<StudentProfile>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => BlocProvider.value(
        value: studentsCubit,
        child: const _ManualAttendanceStudentPicker(),
      ),
    );
    if (student == null || !context.mounted) return;

    final sessionEnded =
        sessionEndTime != null &&
        DateTime.now().toUtc().isAfter(sessionEndTime!.toUtc());
    final confirmation = await showDialog<_ManualAttendanceConfirmation>(
      context: context,
      builder: (_) => _ManualAttendanceConfirmationDialog(
        studentName: student.name,
        reasonRequired: sessionEnded,
      ),
    );
    if (confirmation == null || !context.mounted) return;

    final result = await context.read<GroupAdminCubit>().recordManualAttendance(
      studentId: student.id,
      sessionId: sessionId,
      reason: confirmation.reason,
    );
    if (!context.mounted) return;
    final cubit = context.read<GroupAdminCubit>();
    if (result == null) {
      showAppSnackBar(
        context,
        message:
            cubit.state.errorMessage ??
            AppLocalizations.of(context)!.attendanceManualFailed,
        type: AppSnackBarType.error,
      );
      return;
    }
    final strings = AppLocalizations.of(context)!;
    final message = switch (result.outcome) {
      'AlreadyRecorded' => strings.attendanceManualAlreadyRecorded,
      'PendingApproval' => strings.attendancePendingApproval,
      'PendingCompensation' => strings.attendancePendingCompensation,
      _ => strings.attendanceManualRecorded,
    };
    showAppSnackBar(
      context,
      message: message,
      type: result.outcome == 'AlreadyRecorded'
          ? AppSnackBarType.info
          : result.outcome == 'PendingApproval' ||
                result.outcome == 'PendingCompensation'
          ? AppSnackBarType.warning
          : AppSnackBarType.success,
    );
  }
}

class _ManualAttendanceStudentPicker extends StatefulWidget {
  const _ManualAttendanceStudentPicker();

  @override
  State<_ManualAttendanceStudentPicker> createState() =>
      _ManualAttendanceStudentPickerState();
}

class _ManualAttendanceStudentPickerState
    extends State<_ManualAttendanceStudentPicker> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          16,
          4,
          16,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * .72,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.attendanceManualChooseStudent,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value.trim()),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search_rounded),
                  hintText: strings.attendanceManualSearch,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
                  builder: (context, state) {
                    final students = state.students
                        .where(
                          (student) => student.name.toLowerCase().contains(
                            _query.toLowerCase(),
                          ),
                        )
                        .toList(growable: false);
                    if (state.studentsStatus == FeatureLoadStatus.failure &&
                        state.students.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              state.studentsError ?? strings.authGenericError,
                            ),
                            TextButton(
                              onPressed: () => context
                                  .read<GroupsStudentsCubit>()
                                  .loadStudents(keepFilters: true),
                              child: Text(strings.workspaceRetry),
                            ),
                          ],
                        ),
                      );
                    }
                    if (state.studentsStatus == FeatureLoadStatus.loading &&
                        state.students.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (students.isEmpty) {
                      return Center(
                        child: Text(strings.attendanceManualNoStudents),
                      );
                    }
                    return ListView.builder(
                      itemCount:
                          students.length + (state.studentsHasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == students.length) {
                          return Center(
                            child: TextButton.icon(
                              onPressed:
                                  state.studentsStatus ==
                                      FeatureLoadStatus.loading
                                  ? null
                                  : () => context
                                        .read<GroupsStudentsCubit>()
                                        .loadStudents(
                                          append: true,
                                          keepFilters: true,
                                        ),
                              icon: const Icon(Icons.expand_more_rounded),
                              label: Text(strings.scheduleLoadMore),
                            ),
                          );
                        }
                        final student = students[index];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: AppAvatar(
                            semanticLabel: student.name,
                            imageUrl: student.imageUrl,
                            displayName: student.name,
                            size: 44,
                          ),
                          title: Text(student.name),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).pop(student),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ManualAttendanceConfirmation {
  const _ManualAttendanceConfirmation(this.reason);

  final String? reason;
}

class _ManualAttendanceConfirmationDialog extends StatefulWidget {
  const _ManualAttendanceConfirmationDialog({
    required this.studentName,
    required this.reasonRequired,
  });

  final String studentName;
  final bool reasonRequired;

  @override
  State<_ManualAttendanceConfirmationDialog> createState() =>
      _ManualAttendanceConfirmationDialogState();
}

class _ManualAttendanceConfirmationDialogState
    extends State<_ManualAttendanceConfirmationDialog> {
  final _reasonController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.attendanceManualConfirmTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(strings.attendanceManualConfirmBody(widget.studentName)),
          if (widget.reasonRequired) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _reasonController,
              maxLength: 400,
              minLines: 2,
              maxLines: 4,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
              decoration: InputDecoration(
                labelText: strings.attendanceManualReason,
                errorText: _error,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () {
            final reason = _reasonController.text.trim();
            if (widget.reasonRequired && reason.isEmpty) {
              setState(() => _error = strings.attendanceManualReasonRequired);
              return;
            }
            Navigator.of(context).pop(
              _ManualAttendanceConfirmation(reason.isEmpty ? null : reason),
            );
          },
          child: Text(strings.attendanceManualEntry),
        ),
      ],
    );
  }
}
