import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../features/workspace/domain/workspace_models.dart';
import '../../../features/workspace/presentation/workspace_cubit.dart';
import '../../../l10n/app_localizations.dart';
import 'groups_students_cubit.dart';
import 'groups_students_widgets.dart';

class GroupListTab extends StatelessWidget {
  const GroupListTab({super.key, required this.canEdit});
  final bool canEdit;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
        builder: (context, state) {
          final strings = AppLocalizations.of(context)!;
          final centers = context.select<WorkspaceCubit, List<CenterWorkspace>>(
            (cubit) => cubit.state.centers,
          );
          final dashboard = context.select<WorkspaceCubit, RoleDashboard?>(
            (cubit) => cubit.state.dashboard,
          );
          final now = DateTime.now().toUtc();
          final activeSession = dashboard?.upcomingSessions
              .where(
                (session) =>
                    !now.isBefore(session.startTimeUtc) &&
                    now.isBefore(session.endTimeUtc),
              )
              .firstOrNull;
          final centerNames = {
            for (final center in centers) center.id: center.name,
          };
          if (state.groupsStatus == FeatureLoadStatus.loading &&
              state.groups.isEmpty) {
            return const AppLoadingState();
          }
          if (state.groupsStatus == FeatureLoadStatus.failure &&
              state.groups.isEmpty) {
            return AppErrorState(
              message: state.groupsError ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: () => context.read<GroupsStudentsCubit>().loadGroups(),
            );
          }
          return NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.extentAfter < 280 &&
                  state.groupsHasMore &&
                  state.groupsStatus != FeatureLoadStatus.loading) {
                context.read<GroupsStudentsCubit>().loadGroups(append: true);
              }
              return false;
            },
            child: RefreshIndicator(
              onRefresh: () => context.read<GroupsStudentsCubit>().loadGroups(),
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 16, 24),
                itemCount:
                    state.groups.length +
                    (canEdit ? 1 : 0) +
                    (activeSession == null ? 0 : 1) +
                    1,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  if (canEdit && index == 0) {
                    return AppButton(
                      label: strings.groupCreate,
                      icon: Icons.add_rounded,
                      isExpanded: true,
                      onPressed: () => _openCreate(context),
                    );
                  }
                  final heroIndex = canEdit ? 1 : 0;
                  if (activeSession != null && index == heroIndex) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: ActiveSessionHero(session: activeSession),
                    );
                  }
                  final groupIndex =
                      index -
                      (canEdit ? 1 : 0) -
                      (activeSession == null ? 0 : 1);
                  if (groupIndex == state.groups.length) {
                    return state.groupsStatus == FeatureLoadStatus.loading
                        ? const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        : state.groups.isEmpty
                        ? AppEmptyState(
                            title: strings.groupNoGroups,
                            icon: Icons.groups_outlined,
                          )
                        : const SizedBox.shrink();
                  }
                  final group = state.groups[groupIndex];
                  return GroupListCard(
                    group: group,
                    centerName: centerNames[group.centerId],
                    onTap: () => _openGroup(context, group.id),
                  );
                },
              ),
            ),
          );
        },
      );

  Future<void> _openCreate(BuildContext context) async {
    await context.push(AppRouter.kGroupCreate);
    if (context.mounted) context.read<GroupsStudentsCubit>().loadGroups();
  }

  Future<void> _openGroup(BuildContext context, String id) async {
    await context.push('/workspace/groups/$id');
    if (context.mounted) {
      final cubit = context.read<GroupsStudentsCubit>();
      await cubit.loadGroups();
      await cubit.loadStudents(keepFilters: true);
    }
  }
}
