import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/enrollment_models.dart';
import 'enrollment_actions.dart';
import 'enrollment_cards.dart';
import 'enrollment_cubit.dart';
import 'enrollment_state.dart';

class EnrollmentRequestsScreen extends StatelessWidget {
  const EnrollmentRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.enrollmentStaffRequests),
      ),
      body: BlocBuilder<EnrollmentCubit, EnrollmentState>(
        builder: (context, state) {
          final cubit = context.read<EnrollmentCubit>();
          if (state.loadStatus == EnrollmentLoadStatus.loading &&
              state.staffRequests.isEmpty) {
            return const AppLoadingState();
          }
          if (state.loadStatus == EnrollmentLoadStatus.failure &&
              state.staffRequests.isEmpty) {
            return AppErrorState(
              message: state.loadError ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: () =>
                  cubit.loadStaffRequests(status: state.statusFilter),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.enrollmentSubtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _StatusChip(
                            label: strings.enrollmentFilterAll,
                            selected: state.statusFilter == null,
                            onTap: () => cubit.loadStaffRequests(),
                          ),
                          for (final status in EnrollmentRequestStatus.values)
                            _StatusChip(
                              label: enrollmentRequestStatusLabel(
                                strings,
                                status,
                              ),
                              selected: state.statusFilter == status,
                              onTap: () =>
                                  cubit.loadStaffRequests(status: status),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (state.loadError != null)
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
                  child: Text(
                    state.loadError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () =>
                      cubit.loadStaffRequests(status: state.statusFilter),
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      16,
                      4,
                      16,
                      24,
                    ),
                    itemCount: state.staffRequests.isEmpty
                        ? 1
                        : state.staffRequests.length + (state.hasMore ? 1 : 0),
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      if (state.staffRequests.isEmpty) {
                        return SizedBox(
                          height: MediaQuery.sizeOf(context).height * .42,
                          child: AppEmptyState(
                            title: strings.enrollmentNoStaffRequests,
                            icon: Icons.inbox_outlined,
                          ),
                        );
                      }
                      if (index == state.staffRequests.length) {
                        return Center(
                          child: TextButton.icon(
                            onPressed: state.loadingMore
                                ? null
                                : cubit.loadMore,
                            icon: state.loadingMore
                                ? const SizedBox.square(
                                    dimension: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.expand_more_rounded),
                            label: Text(strings.enrollmentLoadMore),
                          ),
                        );
                      }
                      final request = state.staffRequests[index];
                      return StaffEnrollmentRequestCard(
                        request: request,
                        isBusy: state.isActing,
                        onApprove: () => unawaited(
                          approveEnrollmentRequest(
                            context: context,
                            cubit: cubit,
                            request: request,
                          ),
                        ),
                        onReject: () => unawaited(
                          rejectEnrollmentRequest(
                            context: context,
                            cubit: cubit,
                            request: request,
                          ),
                        ),
                        onSwipe: (direction) => handleEnrollmentSwipe(
                          context: context,
                          cubit: cubit,
                          request: request,
                          direction: direction,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 8),
    child: ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    ),
  );
}
