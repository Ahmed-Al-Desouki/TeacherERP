import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'group_admin_cubit.dart';
import 'widgets/group_attendance_record_card.dart';

class SessionAttendanceScreen extends StatelessWidget {
  const SessionAttendanceScreen({
    super.key,
    required this.sessionId,
    this.groupName,
  });

  final String sessionId;
  final String? groupName;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.attendanceSessionRecords),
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
          if (page == null || page.items.isEmpty) {
            return AppEmptyState(
              title: strings.attendanceSessionRecordsEmpty,
              description: groupName,
              icon: Icons.fact_check_outlined,
            );
          }
          final cubit = context.read<GroupAdminCubit>();
          return RefreshIndicator(
            onRefresh: () => cubit.loadSessionAttendance(sessionId),
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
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
}
