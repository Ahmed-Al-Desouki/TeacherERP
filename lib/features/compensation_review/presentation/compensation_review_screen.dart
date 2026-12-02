import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/widgets/app_approval_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/core/widgets/status_badge.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/features/compensation_review/domain/compensation_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'compensation_cubit.dart';

class CompensationReviewScreen extends StatelessWidget {
  const CompensationReviewScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<CompensationCubit>()..load(),
    child: const _CompensationReviewBody(),
  );
}

class _CompensationReviewBody extends StatelessWidget {
  const _CompensationReviewBody();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.compensationReviewTitle),
        leading: const BackButton(),
      ),
      body: BlocConsumer<CompensationCubit, CompensationState>(
        listenWhen: (previous, current) =>
            previous.busyRecordId != null && current.busyRecordId == null,
        listener: (context, state) => showAppSnackBar(
          context,
          message: state.error
              ? state.errorMessage ?? l10n.authGenericError
              : l10n.compensationDecisionSaved,
          type: state.error ? AppSnackBarType.error : AppSnackBarType.success,
        ),
        builder: (context, state) {
          if (state.loading)
            return const Center(child: CircularProgressIndicator());
          if (state.error && state.items.isEmpty)
            return AppErrorState(
              message: state.errorMessage ?? l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () => context.read<CompensationCubit>().load(),
            );
          if (state.items.isEmpty)
            return AppEmptyState(
              title: l10n.compensationEmptyTitle,
              description: l10n.compensationEmptyDescription,
              icon: Icons.event_available_outlined,
            );
          return RefreshIndicator(
            onRefresh: () => context.read<CompensationCubit>().load(),
            child: ListView.separated(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              itemCount: state.items.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == state.items.length) {
                  return Center(
                    child: TextButton(
                      onPressed: state.loadingMore
                          ? null
                          : () => context.read<CompensationCubit>().load(
                              nextPage: true,
                            ),
                      child: Text(l10n.sessionContentLoadMore),
                    ),
                  );
                }
                final item = state.items[index];
                return _CompensationCard(item: item);
              },
            ),
          );
        },
      ),
    );
  }
}

class _CompensationCard extends StatelessWidget {
  const _CompensationCard({required this.item});
  final PendingCompensation item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final subtitle = item.compensatesGroupName == null
        ? item.groupName
        : '${item.groupName} • ${l10n.compensationFor} ${item.compensatesGroupName}';
    return AppApprovalCard(
      itemKey: ValueKey(item.recordId),
      title: item.studentName,
      subtitle: subtitle,
      timestamp:
          '${l10n.compensationSessionTime}: ${DateFormat.yMMMd(locale).add_jm().format(item.sessionStart)} • ${l10n.compensationRecordedAt}: ${DateFormat.yMMMd(locale).add_jm().format(item.recordedAt)}',
      statusLabel: l10n.attendancePendingCompensation,
      statusTone: StatusBadgeTone.warning,
      avatarImageUrl: item.profileImageUrl,
      avatarDisplayName: item.studentName,
      approveLabel: l10n.attendanceApproveCompensation,
      rejectLabel: l10n.attendanceRejectCompensation,
      onApprove: () => _decide(context, approve: true),
      onReject: () => _decide(context, approve: false),
    );
  }

  Future<void> _decide(BuildContext context, {required bool approve}) async {
    final l10n = AppLocalizations.of(context)!;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.attendanceCompensationDecision),
        content: Text(l10n.attendanceConfirmCompensationDecision),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              approve
                  ? l10n.attendanceApproveCompensation
                  : l10n.attendanceRejectCompensation,
            ),
          ),
        ],
      ),
    );
    if (accepted == true && context.mounted) {
      await context.read<CompensationCubit>().decide(
        item.recordId,
        approve: approve,
      );
    }
  }
}
