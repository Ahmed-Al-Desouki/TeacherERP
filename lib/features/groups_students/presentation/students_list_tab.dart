import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import 'groups_students_cubit.dart';
import 'groups_students_widgets.dart';

class StudentsListTab extends StatelessWidget {
  const StudentsListTab({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
        builder: (context, state) {
          final strings = AppLocalizations.of(context)!;
          if (state.studentsStatus == FeatureLoadStatus.loading &&
              state.students.isEmpty) {
            return const AppLoadingState();
          }
          if (state.studentsStatus == FeatureLoadStatus.failure &&
              state.students.isEmpty) {
            return AppErrorState(
              message: state.studentsError ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: () => context.read<GroupsStudentsCubit>().loadStudents(
                keepFilters: true,
              ),
            );
          }
          return Column(
            children: [
              _StudentFilters(state: state),
              Expanded(
                child: state.students.isEmpty
                    ? AppEmptyState(
                        title: strings.studentsNoStudents,
                        icon: Icons.school_outlined,
                      )
                    : NotificationListener<ScrollNotification>(
                        onNotification: (notification) {
                          if (notification.metrics.extentAfter < 280 &&
                              state.studentsHasMore &&
                              state.studentsStatus !=
                                  FeatureLoadStatus.loading) {
                            context.read<GroupsStudentsCubit>().loadStudents(
                              append: true,
                              keepFilters: true,
                            );
                          }
                          return false;
                        },
                        child: RefreshIndicator(
                          onRefresh: () => context
                              .read<GroupsStudentsCubit>()
                              .loadStudents(keepFilters: true),
                          child: ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              16,
                              8,
                              16,
                              24,
                            ),
                            itemCount: state.students.length + 1,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              if (index == state.students.length) {
                                return state.studentsStatus ==
                                        FeatureLoadStatus.loading
                                    ? const Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      )
                                    : const SizedBox.shrink();
                              }
                              final student = state.students[index];
                              return StudentListCard(
                                student: student,
                                onTap: () => _openStudent(context, student.id),
                              );
                            },
                          ),
                        ),
                      ),
              ),
            ],
          );
        },
      );

  Future<void> _openStudent(BuildContext context, String id) async {
    await context.push('/workspace/students/$id');
    if (context.mounted) {
      await context.read<GroupsStudentsCubit>().loadStudents(keepFilters: true);
    }
  }
}

class _StudentFilters extends StatelessWidget {
  const _StudentFilters({required this.state});
  final GroupsStudentsState state;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final cubit = context.read<GroupsStudentsCubit>();
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _statusChip(strings.allItems, null, cubit),
                _statusChip(
                  strings.studentStatusActive,
                  StudentMembershipStatus.active,
                  cubit,
                ),
                _statusChip(
                  strings.studentStatusSuspended,
                  StudentMembershipStatus.suspended,
                  cubit,
                ),
                _statusChip(
                  strings.studentStatusBlacklisted,
                  StudentMembershipStatus.blacklisted,
                  cubit,
                ),
              ],
            ),
          ),
          DropdownButtonFormField<String>(
            initialValue: state.studentGroupFilter ?? '',
            decoration: InputDecoration(labelText: strings.studentGroupFilter),
            items: [
              DropdownMenuItem(value: '', child: Text(strings.allItems)),
              for (final group in state.groups)
                DropdownMenuItem(value: group.id, child: Text(group.name)),
            ],
            onChanged: (value) => cubit.loadStudents(
              status: state.studentStatusFilter,
              groupId: value?.isEmpty == true ? null : value,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(
    String label,
    StudentMembershipStatus? status,
    GroupsStudentsCubit cubit,
  ) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 8),
    child: ChoiceChip(
      label: Text(label),
      selected: cubit.state.studentStatusFilter == status,
      onSelected: (_) => cubit.loadStudents(
        status: status,
        groupId: cubit.state.studentGroupFilter,
      ),
    ),
  );
}
