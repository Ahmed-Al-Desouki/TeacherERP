import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/utils/session_manager.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../groups_students/domain/groups_students_models.dart';
import '../../groups_students/presentation/groups_students_cubit.dart';
import '../domain/group_admin_models.dart';
import 'group_admin_cubit.dart';

class GroupAdminManagementScreen extends StatelessWidget {
  const GroupAdminManagementScreen({
    super.key,
    required this.groupId,
    this.groupName,
  });

  final String groupId;
  final String? groupName;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final isOwner = getIt<SessionManager>().isTenantOwner;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.groupAdminsTitle),
        actions: [
          if (isOwner)
            IconButton(
              tooltip: strings.groupAdminRequestsTitle,
              onPressed: () => context.push(AppRouter.kGroupAdminRequests),
              icon: const Icon(Icons.assignment_ind_outlined),
            ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<GroupAdminCubit, GroupAdminState>(
            listenWhen: (previous, current) =>
                previous.lastChange != current.lastChange &&
                current.lastChange != null,
            listener: (context, state) {
              final strings = AppLocalizations.of(context)!;
              final result = state.lastChange!;
              showAppSnackBar(
                context,
                message: result.applied
                    ? strings.groupAdminChangeApplied
                    : strings.groupAdminChangePending,
                type: result.applied
                    ? AppSnackBarType.success
                    : AppSnackBarType.info,
              );
            },
          ),
        ],
        child: BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
          builder: (context, studentsState) =>
              BlocBuilder<GroupAdminCubit, GroupAdminState>(
                builder: (context, adminState) {
                  final studentsCubit = context.read<GroupsStudentsCubit>();
                  final adminCubit = context.read<GroupAdminCubit>();
                  return RefreshIndicator(
                    onRefresh: () async {
                      await adminCubit.loadGroupAdmins(groupId);
                      await studentsCubit.loadStudents(
                        groupId: groupId,
                        status: StudentMembershipStatus.active,
                      );
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        16,
                        16,
                        16,
                        24,
                      ),
                      children: [
                        AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                groupName ?? strings.groupAdminsTitle,
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                strings.groupAdminsDescription,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        _AdminsCard(
                          status: adminState.groupAdminsStatus,
                          admins: adminState.groupAdmins,
                          error: adminState.groupAdminsError,
                          onRetry: () => adminCubit.loadGroupAdmins(groupId),
                          onRemove: _confirmRemove,
                        ),
                        const SizedBox(height: 12),
                        AppButton(
                          label: strings.groupAdminAppoint,
                          icon: Icons.person_add_alt_1_rounded,
                          isExpanded: true,
                          isLoading: adminState.busyAction == 'adminChange',
                          onPressed:
                              adminState.groupAdmins.length >= 2 ||
                                  adminState.groupAdminsStatus !=
                                      GroupAdminLoadStatus.success ||
                                  adminState.busyAction != null
                              ? null
                              : () => _openStudentPicker(
                                  context,
                                  studentsState,
                                  onPick: (student) =>
                                      _appointStudent(context, student),
                                ),
                        ),
                        if (adminState.groupAdmins.length >= 2) ...[
                          const SizedBox(height: 6),
                          Text(
                            strings.groupAdminsLimitReached,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                        if (studentsState.studentsStatus ==
                                FeatureLoadStatus.failure &&
                            studentsState.studentsError != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            studentsState.studentsError!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ],
                        if (adminState.errorMessage != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            adminState.errorMessage!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
        ),
      ),
    );
  }

  Future<void> _appointStudent(
    BuildContext context,
    StudentProfile student,
  ) async {
    final result = await context.read<GroupAdminCubit>().changeGroupAdmin(
      groupId: groupId,
      studentId: student.id,
      type: GroupAdminChangeType.appoint,
    );
    if (!context.mounted || result == null) return;
    Navigator.of(context).pop();
  }

  Future<void> _confirmRemove(
    BuildContext context,
    GroupAdminStudent admin,
  ) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.groupAdminRemove),
        content: Text(strings.groupAdminConfirmRemove(admin.fullName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(strings.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(strings.groupAdminRemove),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final result = await context.read<GroupAdminCubit>().changeGroupAdmin(
      groupId: groupId,
      studentId: admin.studentId,
      type: GroupAdminChangeType.remove,
    );
    if (result == null || !context.mounted) return;
  }

  Future<void> _openStudentPicker(
    BuildContext context,
    GroupsStudentsState state, {
    required ValueChanged<StudentProfile> onPick,
  }) async {
    final studentsCubit = context.read<GroupsStudentsCubit>();
    if (state.studentsStatus == FeatureLoadStatus.loading &&
        state.students.isEmpty) {
      return;
    }
    if (state.students.isEmpty &&
        state.studentsStatus != FeatureLoadStatus.failure) {
      await studentsCubit.loadStudents(
        groupId: groupId,
        status: StudentMembershipStatus.active,
      );
    }
    if (!context.mounted) return;
    final cubit = context.read<GroupAdminCubit>();
    final adminIds = cubit.state.groupAdmins
        .map((admin) => admin.studentId)
        .toSet();
    final activeStudents = studentsCubit.state.students
        .where(
          (student) =>
              student.status == StudentMembershipStatus.active &&
              !adminIds.contains(student.id),
        )
        .toList(growable: false);
    final strings = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(sheetContext).height * .72,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 12),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    strings.groupAdminChooseStudent,
                    style: Theme.of(sheetContext).textTheme.titleLarge,
                  ),
                ),
              ),
              Expanded(
                child: activeStudents.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              studentsCubit.state.studentsHasMore
                                  ? strings.groupAdminLoadMoreStudents
                                  : strings.groupAdminNoEligibleStudents,
                              textAlign: TextAlign.center,
                            ),
                            if (studentsCubit.state.studentsHasMore) ...[
                              const SizedBox(height: 10),
                              OutlinedButton.icon(
                                onPressed: () async {
                                  await studentsCubit.loadStudents(
                                    groupId: groupId,
                                    status: StudentMembershipStatus.active,
                                    append: true,
                                    keepFilters: true,
                                  );
                                  if (sheetContext.mounted) {
                                    Navigator.of(sheetContext).pop();
                                    _openStudentPicker(
                                      context,
                                      studentsCubit.state,
                                      onPick: onPick,
                                    );
                                  }
                                },
                                icon: const Icon(Icons.expand_more_rounded),
                                label: Text(strings.scheduleLoadMore),
                              ),
                            ],
                          ],
                        ),
                      )
                    : ListView.separated(
                        itemCount:
                            activeStudents.length +
                            (studentsCubit.state.studentsHasMore ? 1 : 0),
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          if (index == activeStudents.length) {
                            return TextButton.icon(
                              onPressed: () async {
                                await studentsCubit.loadStudents(
                                  groupId: groupId,
                                  status: StudentMembershipStatus.active,
                                  append: true,
                                  keepFilters: true,
                                );
                                if (sheetContext.mounted) {
                                  Navigator.of(sheetContext).pop();
                                  _openStudentPicker(
                                    context,
                                    studentsCubit.state,
                                    onPick: onPick,
                                  );
                                }
                              },
                              icon: const Icon(Icons.expand_more_rounded),
                              label: Text(strings.scheduleLoadMore),
                            );
                          }
                          final student = activeStudents[index];
                          return ListTile(
                            leading: AppAvatar(
                              semanticLabel: student.name,
                              imageUrl: student.imageUrl,
                              displayName: student.name,
                              size: 42,
                            ),
                            title: Text(student.name),
                            trailing: const Icon(
                              Icons.person_add_alt_1_rounded,
                            ),
                            onTap: () => onPick(student),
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

class _AdminsCard extends StatelessWidget {
  const _AdminsCard({
    required this.status,
    required this.admins,
    required this.error,
    required this.onRetry,
    required this.onRemove,
  });

  final GroupAdminLoadStatus status;
  final List<GroupAdminStudent> admins;
  final String? error;
  final VoidCallback onRetry;
  final void Function(BuildContext context, GroupAdminStudent admin) onRemove;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            strings.groupAdminsTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          if (status == GroupAdminLoadStatus.loading && admins.isEmpty)
            const Padding(
              padding: EdgeInsets.all(18),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (status == GroupAdminLoadStatus.failure && admins.isEmpty)
            Column(
              children: [
                Text(error ?? strings.authGenericError),
                TextButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(strings.workspaceRetry),
                ),
              ],
            )
          else if (admins.isEmpty)
            Text(strings.groupAdminsEmpty)
          else
            for (final admin in admins) ...[
              _AdminRow(admin: admin, onRemove: () => onRemove(context, admin)),
              if (admin != admins.last) const Divider(height: 20),
            ],
        ],
      ),
    );
  }
}

class _AdminRow extends StatelessWidget {
  const _AdminRow({required this.admin, required this.onRemove});

  final GroupAdminStudent admin;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Row(
      children: [
        AppAvatar(
          semanticLabel: admin.fullName,
          imageUrl: admin.profileImageUrl,
          displayName: admin.fullName,
          size: 46,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            admin.fullName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        PopupMenuButton<String>(
          tooltip: strings.more,
          onSelected: (_) => onRemove(),
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'remove',
              child: Text(strings.groupAdminRemove),
            ),
          ],
        ),
      ],
    );
  }
}
