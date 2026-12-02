import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/audit/presentation/widgets/audit_detail_sheet.dart';
import 'package:smart_teacher_erp/features/audit/presentation/widgets/audit_entry_card.dart';
import 'package:smart_teacher_erp/features/audit/presentation/widgets/audit_filter_sheet.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'audit_cubit.dart';

class AuditLogScreen extends StatefulWidget {
  const AuditLogScreen({super.key});
  @override
  State<AuditLogScreen> createState() => _AuditLogScreenState();
}

class _AuditLogScreenState extends State<AuditLogScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AuditCubit>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.auditTitle),
        leading: BackButton(onPressed: () => Navigator.of(context).maybePop()),
      ),
      body: BlocBuilder<AuditCubit, AuditState>(
        builder: (context, state) => Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: ActionChip(
                  avatar: const Icon(Icons.filter_list_rounded, size: 18),
                  label: Text(
                    state.targetUserId == null
                        ? l10n.auditAllTargets
                        : l10n.auditFilteredTarget,
                  ),
                  onPressed: () => _filter(state.targetUserId),
                ),
              ),
            ),
            Expanded(
              child: state.loading
                  ? const _AuditSkeleton()
                  : state.error && state.items.isEmpty
                  ? AppErrorState(
                      title: l10n.auditTitle,
                      message: l10n.auditLoadError,
                      retryLabel: l10n.auditRetry,
                      onRetry: () => context.read<AuditCubit>().load(),
                    )
                  : state.items.isEmpty
                  ? AppEmptyState(
                      title: l10n.auditEmpty,
                      icon: Icons.history_rounded,
                    )
                  : RefreshIndicator(
                      onRefresh: () => context.read<AuditCubit>().load(),
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        children: [
                          for (final entry in state.items)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: AuditEntryCard(
                                entry: entry,
                                actorLabel: l10n.auditActor,
                                targetLabel: l10n.auditTarget,
                                onTap: () =>
                                    showAuditDetailSheet(context, entry),
                              ),
                            ),
                          if (state.hasMore)
                            Center(
                              child: TextButton.icon(
                                onPressed: state.loadingMore ? null : _loadMore,
                                icon: state.loadingMore
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.expand_more),
                                label: Text(
                                  state.loadMoreError
                                      ? l10n.auditLoadMoreRetry
                                      : l10n.auditLoadMore,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _filter(String? current) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => AuditFilterSheet(initialTargetUserId: current),
    );
    if (!mounted || result == null) return;
    await context.read<AuditCubit>().load(
      targetUserId: result.isEmpty ? null : result,
      clearTarget: result.isEmpty,
    );
  }

  Future<void> _loadMore() async {
    final l10n = AppLocalizations.of(context)!;
    await context.read<AuditCubit>().loadMore();
    if (mounted && context.read<AuditCubit>().state.loadMoreError) {
      showAppSnackBar(
        context,
        message: l10n.auditLoadMoreError,
        type: AppSnackBarType.error,
      );
    }
  }
}

class _AuditSkeleton extends StatelessWidget {
  const _AuditSkeleton();
  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: Theme.of(context).colorScheme.surface,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (var i = 0; i < 6; i++)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(radius: 21),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(height: 14, width: 160, color: base),
                          const SizedBox(height: 9),
                          Container(
                            height: 10,
                            width: double.infinity,
                            color: base,
                          ),
                          const SizedBox(height: 8),
                          Container(height: 10, width: 110, color: base),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
