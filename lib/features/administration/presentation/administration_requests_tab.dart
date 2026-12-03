import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'admin_teacher_request_card.dart';
import 'administration_cubit.dart';

class AdministrationRequestsTab extends StatefulWidget {
  const AdministrationRequestsTab({super.key});

  @override
  State<AdministrationRequestsTab> createState() =>
      _AdministrationRequestsTabState();
}

class _AdministrationRequestsTabState extends State<AdministrationRequestsTab> {
  static const _statuses = <String?>[
    null,
    'Pending',
    'Approved',
    'Rejected',
    'Expired',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AdministrationCubit>().loadTeacherRequests();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final labels = <String>[
      l10n.adminRequestsAll,
      l10n.adminRequestsPending,
      l10n.adminRequestsApproved,
      l10n.adminRequestsRejected,
      l10n.adminRequestsExpired,
    ];
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.requests, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          BlocBuilder<AdministrationCubit, AdministrationState>(
            builder: (context, state) => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var index = 0; index < _statuses.length; index++) ...[
                    if (index > 0) const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(labels[index]),
                      selected: state.selectedRequestStatus == _statuses[index],
                      onSelected: (_) => context
                          .read<AdministrationCubit>()
                          .loadTeacherRequests(status: _statuses[index]),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: BlocBuilder<AdministrationCubit, AdministrationState>(
              builder: (context, state) {
                if (state.isLoadingRequests && state.requests.isEmpty) {
                  return const AppLoadingState();
                }
                if (state.errorMessage != null && state.requests.isEmpty) {
                  return AppErrorState(
                    message: state.errorMessage!,
                    retryLabel: l10n.workspaceRetry,
                    onRetry: () =>
                        context.read<AdministrationCubit>().loadTeacherRequests(
                          status: state.selectedRequestStatus,
                        ),
                  );
                }
                if (state.requests.isEmpty) {
                  return AppCard(
                    child: Column(
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 36,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 8),
                        Text(l10n.adminNoRequests),
                      ],
                    ),
                  );
                }
                final hasFooter =
                    state.errorMessage != null ||
                    state.isLoadingMoreRequests ||
                    state.requestHasMore;
                return ListView.builder(
                  padding: const EdgeInsets.only(bottom: 16),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  itemCount: state.requests.length + (hasFooter ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index < state.requests.length) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AdminTeacherRequestCard(
                          key: ValueKey(state.requests[index].id),
                          request: state.requests[index],
                        ),
                      );
                    }
                    if (state.errorMessage != null) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Column(
                          children: [
                            Text(
                              state.errorMessage!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                            TextButton.icon(
                              onPressed: context
                                  .read<AdministrationCubit>()
                                  .loadMoreTeacherRequests,
                              icon: const Icon(Icons.refresh_rounded),
                              label: Text(l10n.workspaceRetry),
                            ),
                          ],
                        ),
                      );
                    }
                    if (state.isLoadingMoreRequests) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return Center(
                      child: TextButton.icon(
                        onPressed: context
                            .read<AdministrationCubit>()
                            .loadMoreTeacherRequests,
                        icon: const Icon(Icons.expand_more_rounded),
                        label: Text(l10n.centerLoadMore),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
