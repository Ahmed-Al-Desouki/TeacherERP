import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../enrollment/presentation/enrollment_cubit.dart';
import '../../enrollment/presentation/student_move_action.dart';
import 'student_detail_sections.dart';
import 'groups_students_cubit.dart';
import 'student_status_actions.dart';

class StudentDetailScreen extends StatelessWidget {
  const StudentDetailScreen({super.key, required this.studentId});
  final String studentId;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.studentDetails),
      ),
      body: BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
        builder: (context, state) {
          if (state.studentDetailsStatus == FeatureLoadStatus.loading &&
              state.studentDetails == null) {
            return const AppLoadingState();
          }
          if (state.studentDetailsStatus == FeatureLoadStatus.failure &&
              state.studentDetails == null) {
            return AppErrorState(
              message: state.errorMessage ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: () => context
                  .read<GroupsStudentsCubit>()
                  .loadStudentDetails(studentId),
            );
          }
          final student = state.studentDetails;
          if (student == null) return const AppLoadingState();
          return RefreshIndicator(
            onRefresh: () => context
                .read<GroupsStudentsCubit>()
                .loadStudentDetails(studentId),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
              children: [
                StudentOverviewCard(student: student),
                const SizedBox(height: 12),
                StudentContactCard(student: student),
                const SizedBox(height: 12),
                StudentGroupsCard(groups: student.activeGroups),
                if (student.activeGroups.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: OutlinedButton.icon(
                      onPressed: () => unawaited(
                        showStudentMoveAction(
                          context: context,
                          enrollmentCubit: context.read<EnrollmentCubit>(),
                          studentId: studentId,
                          sourceGroupId: student.activeGroups.first.id,
                          sourceGroupName: student.activeGroups.first.name,
                        ),
                      ),
                      icon: const Icon(Icons.drive_file_move_outline),
                      label: Text(strings.enrollmentMoveStudent),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                StudentStatusActions(student: student, studentId: studentId),
              ],
            ),
          );
        },
      ),
    );
  }
}
