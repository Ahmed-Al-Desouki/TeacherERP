import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'schedule_actions.dart';
import 'schedule_cubit.dart';
import 'schedule_session_card.dart';
import 'schedule_state.dart';

class ScheduleManagementScreen extends StatelessWidget {
  const ScheduleManagementScreen({super.key, required this.canMoveSessions});

  final bool canMoveSessions;

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<ScheduleCubit, ScheduleState>(
    builder: (context, state) {
      final cubit = context.read<ScheduleCubit>();
      final strings = AppLocalizations.of(context)!;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  strings.scheduleManagementTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 3),
                Text(
                  strings.scheduleManagementSubtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: state.isMutating || state.groups.isEmpty
                          ? null
                          : () => unawaited(
                              showScheduleAddSession(
                                context: context,
                                cubit: cubit,
                                groups: state.groups,
                              ),
                            ),
                      icon: const Icon(Icons.add_rounded),
                      label: Text(strings.scheduleExtraSession),
                    ),
                    if (canMoveSessions)
                      OutlinedButton.icon(
                        onPressed: state.isMutating
                            ? null
                            : () => unawaited(
                                showScheduleBulkActions(
                                  context: context,
                                  cubit: cubit,
                                  state: state,
                                  groups: state.groups,
                                ),
                              ),
                        icon: const Icon(Icons.tune_rounded),
                        label: Text(strings.scheduleBulkMenu),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                AppCard(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: state.isMutating
                              ? null
                              : () => _pickRange(context, state, cubit),
                          icon: const Icon(Icons.date_range_rounded),
                          label: Text(
                            '${MaterialLocalizations.of(context).formatShortDate(state.from)} – ${MaterialLocalizations.of(context).formatShortDate(state.to)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String?>(
                          key: ValueKey(state.selectedGroupId),
                          initialValue: state.selectedGroupId,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: strings.scheduleFilterGroups,
                            contentPadding:
                                const EdgeInsetsDirectional.fromSTEB(
                                  10,
                                  8,
                                  8,
                                  8,
                                ),
                          ),
                          items: [
                            DropdownMenuItem<String?>(
                              value: null,
                              child: Text(
                                strings.scheduleAllGroups,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            for (final group in state.groups)
                              DropdownMenuItem<String?>(
                                value: group.id,
                                child: Text(
                                  group.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: state.isMutating
                              ? null
                              : (groupId) => cubit.setFilters(
                                  from: state.from,
                                  to: state.to,
                                  groupId: groupId,
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.isMutating) ...[
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(minHeight: 2),
                ],
                if (state.groupsStatus == ScheduleLoadStatus.failure) ...[
                  const SizedBox(height: 6),
                  _InlineFailure(
                    message: state.groupsError ?? strings.authGenericError,
                    onRetry: cubit.loadGroups,
                  ),
                ],
              ],
            ),
          ),
          Expanded(child: _sessionsBody(context, state, cubit)),
        ],
      );
    },
  );

  Widget _sessionsBody(
    BuildContext context,
    ScheduleState state,
    ScheduleCubit cubit,
  ) {
    final strings = AppLocalizations.of(context)!;
    if (state.sessionsStatus == ScheduleLoadStatus.loading &&
        state.sessions.isEmpty) {
      return const AppLoadingState();
    }
    if (state.sessionsStatus == ScheduleLoadStatus.failure &&
        state.sessions.isEmpty) {
      return AppErrorState(
        message: state.sessionsError ?? strings.authGenericError,
        retryLabel: strings.workspaceRetry,
        onRetry: cubit.refresh,
      );
    }
    if (state.sessions.isEmpty) {
      return RefreshIndicator(
        onRefresh: cubit.refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: MediaQuery.sizeOf(context).height * .38,
              child: AppEmptyState(
                title: strings.scheduleNoSessions,
                description: strings.scheduleNoSessionsDescription,
                icon: Icons.event_note_outlined,
                actionLabel: strings.workspaceRetry,
                onAction: cubit.refresh,
              ),
            ),
          ],
        ),
      );
    }

    final hasError = state.sessionsError != null;
    final itemCount =
        state.sessions.length + (hasError ? 1 : 0) + (state.hasMore ? 1 : 0);
    return RefreshIndicator(
      onRefresh: cubit.refresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 20),
        itemCount: itemCount,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          if (hasError && index == 0) {
            return _InlineFailure(
              message: state.sessionsError!,
              onRetry: cubit.refresh,
            );
          }
          final sessionIndex = index - (hasError ? 1 : 0);
          if (sessionIndex == state.sessions.length) {
            return Center(
              child: TextButton.icon(
                onPressed: state.isLoadingMore
                    ? null
                    : () => cubit.loadSessions(
                        from: state.from,
                        to: state.to,
                        groupId: state.selectedGroupId,
                        append: true,
                      ),
                icon: state.isLoadingMore
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.expand_more_rounded),
                label: Text(strings.scheduleLoadMore),
              ),
            );
          }
          final session = state.sessions[sessionIndex];
          return ScheduleSessionCard(
            session: session,
            canMove: canMoveSessions,
            isBusy: state.isMutating,
            onAction: (action) {
              if (action == ScheduleSessionAction.attendance) {
                context.push(
                  AppRouter.kSessionAttendance.replaceFirst(':id', session.id),
                  extra: session.groupName,
                );
                return;
              }
              if (action == ScheduleSessionAction.materials) {
                context.push(
                  AppRouter.kSessionContent.replaceFirst(':id', session.id),
                  extra: session,
                );
                return;
              }
              unawaited(
                handleScheduleSessionAction(
                  context: context,
                  cubit: cubit,
                  session: session,
                  action: action,
                  groups: state.groups,
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _pickRange(
    BuildContext context,
    ScheduleState state,
    ScheduleCubit cubit,
  ) async {
    final firstDate = DateUtils.dateOnly(DateTime.now());
    final start = state.from.isBefore(firstDate) ? firstDate : state.from;
    final end = state.to.isBefore(start) ? start : state.to;
    final selected = await showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: firstDate.add(const Duration(days: 1095)),
      initialDateRange: DateTimeRange(start: start, end: end),
      helpText: AppLocalizations.of(context)!.scheduleDateRange,
    );
    if (selected == null || !context.mounted) return;
    final from = DateUtils.dateOnly(selected.start);
    final to = DateTime(
      selected.end.year,
      selected.end.month,
      selected.end.day,
      23,
      59,
      59,
      999,
    );
    if (to.toUtc().difference(from.toUtc()) > const Duration(days: 62)) {
      showAppSnackBar(
        context,
        message: AppLocalizations.of(context)!.scheduleDateRangeInvalid,
        type: AppSnackBarType.warning,
      );
      return;
    }
    await cubit.setFilters(from: from, to: to, groupId: state.selectedGroupId);
  }
}

class _InlineFailure extends StatelessWidget {
  const _InlineFailure({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => AppCard(
    color: Theme.of(context).colorScheme.errorContainer,
    padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 6, 8),
    child: Row(
      children: [
        Expanded(
          child: Text(
            message,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
          ),
        ),
        IconButton(
          tooltip: AppLocalizations.of(context)!.workspaceRetry,
          onPressed: onRetry,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
    ),
  );
}
