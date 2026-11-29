import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/center_models.dart';
import 'centers_cubit.dart';
import 'widgets/center_common_widgets.dart';

class CenterRequestsTab extends StatelessWidget {
  const CenterRequestsTab({super.key});
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            tabs: [
              Tab(text: strings.centerSentRequests),
              Tab(text: strings.centerReceivedRequests),
            ],
          ),
          const Expanded(
            child: TabBarView(
              children: [
                _RequestList(incoming: false),
                _RequestList(incoming: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RequestList extends StatefulWidget {
  const _RequestList({required this.incoming});
  final bool incoming;
  @override
  State<_RequestList> createState() => _RequestListState();
}

class _RequestListState extends State<_RequestList> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  void _load({bool append = false}) {
    final cubit = context.read<CentersCubit>();
    if (widget.incoming) {
      cubit.loadReceivedRequests(append: append);
    } else {
      cubit.loadMyRequests(append: append);
    }
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<CentersCubit, CentersState>(
    builder: (context, state) {
      final requests = widget.incoming
          ? state.receivedRequests
          : state.myRequests;
      final status = widget.incoming
          ? state.receivedStatus
          : state.myRequestsStatus;
      final error = widget.incoming
          ? state.receivedError
          : state.myRequestsError;
      final hasMore = widget.incoming
          ? state.receivedHasMore
          : state.myRequestsHasMore;
      if (status == CenterContentStatus.loading && requests.isEmpty)
        return const CenterLoadingList(count: 2);
      if (status == CenterContentStatus.failure && requests.isEmpty)
        return _RequestEmpty(text: error ?? '', onRetry: _load);
      if (requests.isEmpty)
        return _RequestEmpty(
          text: widget.incoming
              ? AppLocalizations.of(context)!.centerNoReceivedRequests
              : AppLocalizations.of(context)!.centerNoSentRequests,
        );
      return RefreshIndicator(
        onRefresh: () async => _load(),
        child: ListView.separated(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 20),
          itemCount: requests.length + (hasMore ? 1 : 0),
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            if (index == requests.length)
              return Center(
                child: TextButton(
                  onPressed: () => _load(append: true),
                  child: Text(AppLocalizations.of(context)!.centerLoadMore),
                ),
              );
            return _RequestCard(
              request: requests[index],
              incoming: widget.incoming,
            );
          },
        ),
      );
    },
  );
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.request, required this.incoming});
  final CenterJoinRequest request;
  final bool incoming;
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final cubit = context.read<CentersCubit>();
    final pending = request.status == CenterJoinRequestStatus.pending;
    final actions = pending && (incoming || !incoming);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CenterIconBadge(
                icon: Icons.school_rounded,
                color: Color(0xff0F766E),
                size: 40,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      incoming ? request.teacherName : request.centerName,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      incoming ? request.centerName : request.teacherName,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              CenterRequestStatusBadge(status: request.status),
              if (actions)
                PopupMenuButton<String>(
                  onSelected: (action) async {
                    if (action == 'reject') {
                      final reason = await _askRejectReason(context);
                      if (reason == null) return;
                      await cubit.rejectJoinRequest(request.id, reason: reason);
                      if (!context.mounted) return;
                      _feedback(context, cubit, strings.centerRejectSuccess);
                    } else if (action == 'approve') {
                      await cubit.approveJoinRequest(request.id);
                      if (!context.mounted) return;
                      _feedback(context, cubit, strings.centerApproveSuccess);
                    } else if (action == 'resend') {
                      await cubit.resendJoinRequest(request.id);
                      if (!context.mounted) return;
                      _feedback(context, cubit, strings.centerResendSuccess);
                    } else if (action == 'cancel') {
                      await cubit.cancelJoinRequest(request.id);
                      if (!context.mounted) return;
                      _feedback(context, cubit, strings.centerCancelSuccess);
                    }
                  },
                  itemBuilder: (_) => incoming
                      ? [
                          PopupMenuItem(
                            value: 'approve',
                            child: Text(strings.centerApprove),
                          ),
                          PopupMenuItem(
                            value: 'reject',
                            child: Text(strings.centerReject),
                          ),
                        ]
                      : [
                          PopupMenuItem(
                            value: 'resend',
                            child: Text(strings.centerResend),
                          ),
                          PopupMenuItem(
                            value: 'cancel',
                            child: Text(strings.centerCancelRequest),
                          ),
                        ],
                ),
            ],
          ),
          if (request.subject?.isNotEmpty == true)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '${strings.centerTeacherSubject}: ${request.subject}',
              ),
            ),
          if (request.teacherEmail?.isNotEmpty == true && incoming)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(request.teacherEmail!),
            ),
          if (request.decisionNote?.isNotEmpty == true)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(request.decisionNote!),
            ),
        ],
      ),
    );
  }

  Future<String?> _askRejectReason(BuildContext context) async {
    final controller = TextEditingController();
    final strings = AppLocalizations.of(context)!;
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.centerRejectReasonTitle),
        content: TextField(
          controller: controller,
          maxLength: 300,
          maxLines: 3,
          decoration: InputDecoration(hintText: strings.centerRejectReasonHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: Text(strings.centerReject),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  void _feedback(BuildContext context, CentersCubit cubit, String success) {
    if (!context.mounted) return;
    final error = cubit.state.errorMessage;
    showAppSnackBar(
      context,
      message: error ?? success,
      type: error == null ? AppSnackBarType.success : AppSnackBarType.error,
    );
  }
}

class _RequestEmpty extends StatelessWidget {
  const _RequestEmpty({required this.text, this.onRetry});
  final String text;
  final VoidCallback? onRetry;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.inbox_outlined, size: 42),
          const SizedBox(height: 12),
          Text(text, textAlign: TextAlign.center),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              child: Text(AppLocalizations.of(context)!.workspaceRetry),
            ),
        ],
      ),
    ),
  );
}
