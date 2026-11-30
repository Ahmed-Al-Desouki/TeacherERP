import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/utils/session_manager.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'package:smart_teacher_erp/core/routing/app_router.dart';
import 'group_detail_sections.dart';
import 'groups_students_cubit.dart';

class GroupDetailScreen extends StatelessWidget {
  const GroupDetailScreen({super.key, required this.groupId});
  final String groupId;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final owner = getIt<SessionManager>().isTenantOwner;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.groupDetails),
        actions: [
          PopupMenuButton<_GroupAction>(
            tooltip: strings.more,
            onSelected: (action) => _openAction(context, action),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: _GroupAction.admins,
                child: GroupMenuItem(
                  icon: Icons.manage_accounts_outlined,
                  label: strings.groupAdminsTitle,
                ),
              ),
              if (owner) ...[
                PopupMenuItem(
                  value: _GroupAction.edit,
                  child: GroupMenuItem(
                    icon: Icons.edit_outlined,
                    label: strings.groupEdit,
                  ),
                ),
                PopupMenuItem(
                  value: _GroupAction.schedule,
                  child: GroupMenuItem(
                    icon: Icons.calendar_month_outlined,
                    label: strings.groupSchedule,
                  ),
                ),
                PopupMenuItem(
                  value: _GroupAction.codes,
                  child: GroupMenuItem(
                    icon: Icons.qr_code_2_rounded,
                    label: strings.groupJoinCodes,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
      body: BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
        builder: (context, state) {
          if (state.groupStatus == FeatureLoadStatus.loading &&
              state.group == null) {
            return const AppLoadingState();
          }
          if (state.groupStatus == FeatureLoadStatus.failure &&
              state.group == null) {
            return AppErrorState(
              message: state.errorMessage ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: () =>
                  context.read<GroupsStudentsCubit>().loadGroup(groupId),
            );
          }
          final group = state.group;
          if (group == null) return const AppLoadingState();
          return RefreshIndicator(
            onRefresh: () async {
              await context.read<GroupsStudentsCubit>().loadGroup(groupId);
              if (!context.mounted) return;
              await context.read<GroupsStudentsCubit>().loadStudents(
                groupId: groupId,
              );
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              children: [
                GroupSummaryCard(group: group),
                const SizedBox(height: 14),
                GroupScheduleCard(group: group),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.groups_2_outlined,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        strings.studentsTab,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (state.studentsStatus == FeatureLoadStatus.loading &&
                    state.students.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.studentsStatus == FeatureLoadStatus.failure &&
                    state.students.isEmpty)
                  AppErrorState(
                    message: state.studentsError ?? strings.authGenericError,
                    retryLabel: strings.workspaceRetry,
                    onRetry: () => context
                        .read<GroupsStudentsCubit>()
                        .loadStudents(groupId: groupId),
                  )
                else if (state.students.isEmpty)
                  AppEmptyState(
                    title: strings.groupNoStudents,
                    icon: Icons.school_outlined,
                  )
                else
                  for (final student in state.students)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GroupStudentRow(
                        student: student,
                        onTap: () => _openStudent(context, student.id),
                      ),
                    ),
                if (state.studentsHasMore)
                  TextButton.icon(
                    onPressed: state.studentsStatus == FeatureLoadStatus.loading
                        ? null
                        : () => context
                              .read<GroupsStudentsCubit>()
                              .loadStudents(groupId: groupId, append: true),
                    icon: const Icon(Icons.expand_more_rounded),
                    label: Text(strings.more),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _openAction(BuildContext context, _GroupAction action) async {
    final path = switch (action) {
      _GroupAction.admins => AppRouter.kGroupAdmins.replaceFirst(
        ':id',
        groupId,
      ),
      _GroupAction.edit => '/workspace/groups/$groupId/edit',
      _GroupAction.schedule => '/workspace/groups/$groupId/schedule',
      _GroupAction.codes => '/workspace/groups/$groupId/join-codes',
    };
    await context.push(
      path,
      extra: action == _GroupAction.admins
          ? context.read<GroupsStudentsCubit>().state.group?.name
          : null,
    );
    if (!context.mounted) return;
    await context.read<GroupsStudentsCubit>().loadGroup(groupId);
    if (!context.mounted) return;
    await context.read<GroupsStudentsCubit>().loadStudents(groupId: groupId);
  }

  Future<void> _openStudent(BuildContext context, String studentId) async {
    await context.push('/workspace/students/$studentId');
    if (!context.mounted) return;
    await context.read<GroupsStudentsCubit>().loadStudents(groupId: groupId);
  }
}

enum _GroupAction { admins, edit, schedule, codes }
