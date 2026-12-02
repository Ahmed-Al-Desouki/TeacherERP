import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/finance/domain/finance_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'receipt_approvals_cubit.dart';
import 'receipt_approvals_widgets.dart';

class ReceiptApprovalsScreen extends StatelessWidget {
  const ReceiptApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ReceiptApprovalsCubit>()..load(),
    child: const _ReceiptApprovalsBody(),
  );
}

class _ReceiptApprovalsBody extends StatelessWidget {
  const _ReceiptApprovalsBody();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(l10n.pendingReceiptReviews),
      ),
      body: BlocConsumer<ReceiptApprovalsCubit, ReceiptApprovalsState>(
        listenWhen: (previous, current) =>
            previous.decisionSequence != current.decisionSequence ||
            (previous.error != current.error &&
                current.error &&
                current.decisionSequence == 0),
        listener: (context, state) {
          if (state.decisionSequence > 0) {
            final failed = state.decisionError;
            showAppSnackBar(
              context,
              message: failed
                  ? l10n.authGenericError
                  : state.lastDecisionApproved
                  ? l10n.financeReceiptApproved
                  : l10n.financeReceiptRejected,
              type: failed ? AppSnackBarType.error : AppSnackBarType.success,
            );
          } else if (state.error) {
            showAppSnackBar(
              context,
              message: state.errorMessage ?? l10n.authGenericError,
              type: AppSnackBarType.error,
            );
          }
        },
        builder: (context, state) {
          if (state.loading && state.items.isEmpty) {
            return const ReceiptApprovalsLoading();
          }
          if (state.error && state.items.isEmpty) {
            return AppErrorState(
              message: state.errorMessage ?? l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () => context.read<ReceiptApprovalsCubit>().load(),
            );
          }
          if (state.items.isEmpty) {
            return AppEmptyState(
              title: l10n.financeReceiptsEmptyTitle,
              description: l10n.financeReceiptsEmptyDescription,
              icon: Icons.receipt_long_outlined,
            );
          }
          return RefreshIndicator(
            onRefresh: () => context.read<ReceiptApprovalsCubit>().load(),
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              itemCount: state.items.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == state.items.length) {
                  return ReceiptApprovalsLoadMore(
                    loading: state.loadingMore,
                    onPressed: () => context
                        .read<ReceiptApprovalsCubit>()
                        .load(nextPage: true),
                  );
                }
                final item = state.items[index];
                return ReceiptApprovalCard(
                  item: item,
                  busy: state.busyTransactionId == item.id,
                  onApprove: () => context.read<ReceiptApprovalsCubit>().decide(
                    item.id,
                    approve: true,
                  ),
                  onReject: () => unawaited(
                    _confirmAndReject(context, item),
                  ),
                  confirmSwipeDismiss: (direction) async =>
                      direction != DismissDirection.endToStart ||
                      await _confirmRejectDialog(context),
                  onSwipeReject: () => context
                      .read<ReceiptApprovalsCubit>()
                      .decide(item.id, approve: false),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Future<bool> _confirmRejectDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.financeReceiptRejectConfirmationTitle),
        content: Text(l10n.financeReceiptRejectConfirmationBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.teacherRequestReject),
          ),
        ],
      ),
    );
    return accepted == true;
  }

  Future<void> _confirmAndReject(
    BuildContext context,
    PendingFinanceReceipt item,
  ) async {
    if (!await _confirmRejectDialog(context) || !context.mounted) return;
    await context.read<ReceiptApprovalsCubit>().decide(item.id, approve: false);
  }
}
