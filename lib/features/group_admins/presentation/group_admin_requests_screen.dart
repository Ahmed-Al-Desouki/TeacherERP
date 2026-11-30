import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/group_admin_models.dart';
import 'group_admin_cubit.dart';

class GroupAdminRequestsScreen extends StatefulWidget {
  const GroupAdminRequestsScreen({super.key});

  @override
  State<GroupAdminRequestsScreen> createState() =>
      _GroupAdminRequestsScreenState();
}

class _GroupAdminRequestsScreenState extends State<GroupAdminRequestsScreen> {
  GroupAdminRequestStatus? _filter = GroupAdminRequestStatus.pending;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.groupAdminRequestsTitle),
      ),
      body: BlocBuilder<GroupAdminCubit, GroupAdminState>(
        builder: (context, state) {
          final page = state.requests;
          if (page == null &&
              state.requestsStatus == GroupAdminLoadStatus.loading) {
            return const AppLoadingState();
          }
          if (page == null &&
              state.requestsStatus == GroupAdminLoadStatus.failure) {
            return AppErrorState(
              message: state.requestsError ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: () =>
                  context.read<GroupAdminCubit>().loadRequests(status: _filter),
            );
          }
          final cubit = context.read<GroupAdminCubit>();
          return RefreshIndicator(
            onRefresh: () => cubit.loadRequests(status: _filter),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              children: [
                Text(
                  strings.groupAdminRequestsSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<GroupAdminRequestStatus?>(
                  initialValue: _filter,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: strings.groupAdminRequestFilter,
                    prefixIcon: const Icon(Icons.filter_list_rounded),
                  ),
                  items: [
                    DropdownMenuItem<GroupAdminRequestStatus?>(
                      value: null,
                      child: Text(strings.groupAdminRequestAll),
                    ),
                    for (final status in GroupAdminRequestStatus.values)
                      DropdownMenuItem<GroupAdminRequestStatus?>(
                        value: status,
                        child: Text(_statusLabel(strings, status.wireValue)),
                      ),
                  ],
                  onChanged:
                      state.busyAction != null ||
                          state.requestsStatus == GroupAdminLoadStatus.loading
                      ? null
                      : (value) {
                          setState(() => _filter = value);
                          cubit.loadRequests(status: value);
                        },
                ),
                const SizedBox(height: 14),
                if (page == null || page.items.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    child: AppEmptyState(
                      title: strings.groupAdminRequestsEmpty,
                      icon: Icons.assignment_turned_in_outlined,
                    ),
                  )
                else ...[
                  for (final request in page.items) ...[
                    _RequestCard(
                      request: request,
                      busy:
                          state.busyAction != null ||
                          state.requestsStatus == GroupAdminLoadStatus.loading,
                      onApprove: () => _approve(request),
                      onReject: () => _reject(request),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (page.hasMore)
                    Center(
                      child: TextButton.icon(
                        onPressed:
                            state.requestsStatus == GroupAdminLoadStatus.loading
                            ? null
                            : () => cubit.loadRequests(
                                status: _filter,
                                append: true,
                              ),
                        icon:
                            state.requestsStatus == GroupAdminLoadStatus.loading
                            ? const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.expand_more_rounded),
                        label: Text(strings.scheduleLoadMore),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _approve(GroupAdminRequestItem request) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.groupAdminApproveRequest),
        content: Text(strings.groupAdminConfirmApprove(request.studentName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(strings.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(strings.groupAdminApproveRequest),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final success = await context.read<GroupAdminCubit>().approveRequest(
      request.id,
      status: _filter,
    );
    if (mounted) {
      showAppSnackBar(
        context,
        message: success
            ? strings.groupAdminRequestDecisionSaved
            : context.read<GroupAdminCubit>().state.errorMessage ??
                  strings.authGenericError,
        type: success ? AppSnackBarType.success : AppSnackBarType.error,
      );
    }
  }

  Future<void> _reject(GroupAdminRequestItem request) async {
    final strings = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    bool? confirmed;
    try {
      confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(strings.groupAdminRejectRequest),
          content: AppTextField(
            controller: controller,
            label: strings.groupAdminRejectNote,
            hint: strings.groupAdminRejectNoteHint,
            maxLength: 300,
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(strings.teamCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(strings.groupAdminRejectRequest),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      final success = await context.read<GroupAdminCubit>().rejectRequest(
        request.id,
        note: controller.text,
        status: _filter,
      );
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: success
            ? strings.groupAdminRequestDecisionSaved
            : context.read<GroupAdminCubit>().state.errorMessage ??
                  strings.authGenericError,
        type: success ? AppSnackBarType.success : AppSnackBarType.error,
      );
    } finally {
      controller.dispose();
    }
  }

  String _statusLabel(AppLocalizations strings, String status) =>
      switch (status) {
        'Pending' => strings.groupAdminRequestPending,
        'Approved' => strings.groupAdminRequestApproved,
        'Rejected' => strings.groupAdminRequestRejected,
        _ => status,
      };
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.request,
    required this.busy,
    required this.onApprove,
    required this.onReject,
  });

  final GroupAdminRequestItem request;
  final bool busy;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final createdAt = DateFormat.yMMMd(
      locale,
    ).add_Hm().format(request.createdAt.toLocal());
    final isPending = request.status == 'Pending';
    final statusTone = switch (request.status) {
      'Pending' => StatusBadgeTone.warning,
      'Approved' => StatusBadgeTone.success,
      'Rejected' => StatusBadgeTone.neutral,
      _ => StatusBadgeTone.info,
    };
    final typeLabel = request.type == 'Appoint'
        ? strings.groupAdminRequestAppoint
        : strings.groupAdminRequestRemove;
    final statusLabel = switch (request.status) {
      'Pending' => strings.groupAdminRequestPending,
      'Approved' => strings.groupAdminRequestApproved,
      'Rejected' => strings.groupAdminRequestRejected,
      _ => request.status,
    };

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                request.type == 'Appoint'
                    ? Icons.person_add_alt_1_rounded
                    : Icons.person_remove_alt_1_rounded,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  request.studentName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              StatusBadge(label: statusLabel, tone: statusTone),
            ],
          ),
          const SizedBox(height: 8),
          Text('$typeLabel · ${request.groupName}'),
          const SizedBox(height: 4),
          Text(
            '${strings.groupAdminRequestedBy}: ${request.requestedByName ?? strings.groupAdminUnknownRequester}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            createdAt,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (request.decisionNote?.isNotEmpty == true) ...[
            const SizedBox(height: 8),
            Text(
              '${strings.groupAdminDecisionNote}: ${request.decisionNote}',
              style: theme.textTheme.bodySmall,
            ),
          ],
          if (isPending) ...[
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 6,
              children: [
                OutlinedButton.icon(
                  onPressed: busy ? null : onReject,
                  icon: const Icon(Icons.close_rounded),
                  label: Text(strings.groupAdminRejectRequest),
                ),
                FilledButton.icon(
                  onPressed: busy ? null : onApprove,
                  icon: const Icon(Icons.check_rounded),
                  label: Text(strings.groupAdminApproveRequest),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
