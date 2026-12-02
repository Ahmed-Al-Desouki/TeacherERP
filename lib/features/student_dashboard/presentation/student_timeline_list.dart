import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/routing/app_router.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/core/widgets/status_badge.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_timeline_cubit.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_no_membership_state.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class StudentTimelineList extends StatelessWidget {
  const StudentTimelineList({super.key});

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<StudentTimelineCubit, StudentTimelineState>(
    builder: (context, state) {
      final l10n = AppLocalizations.of(context)!;
      if (state.loading) {
        return const Padding(
          padding: EdgeInsets.all(20),
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (state.noMembership) return const StudentNoMembershipState();
      if (state.failed && state.items.isEmpty) {
        return AppErrorState(
          message: l10n.authGenericError,
          retryLabel: l10n.workspaceRetry,
          onRetry: () => context.read<StudentTimelineCubit>().load(),
        );
      }
      if (state.items.isEmpty)
        return AppCard(child: Text(l10n.studentTimelineEmpty));
      return Column(
        children: [
          ...state.items.map((item) {
            final status = item.isCancelled
                ? (l10n.studentTimelineCancelled, StatusBadgeTone.error)
                : switch (item.attendanceStatus) {
                    'Present' => (
                      l10n.attendanceStatusPresent,
                      StatusBadgeTone.success,
                    ),
                    'Absent' => (
                      l10n.attendanceStatusAbsent,
                      StatusBadgeTone.error,
                    ),
                    'PendingCompensation' => (
                      l10n.attendancePendingCompensation,
                      StatusBadgeTone.warning,
                    ),
                    'Rejected' => (
                      l10n.attendanceStatusRejected,
                      StatusBadgeTone.neutral,
                    ),
                    _ => (
                      l10n.studentAttendanceUnknown,
                      StatusBadgeTone.neutral,
                    ),
                  };
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      item.groupName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag()).add_jm().format(item.startTime)} – ${DateFormat.jm().format(item.endTime)}',
                      textDirection: ui.TextDirection.ltr,
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: StatusBadge(label: status.$1, tone: status.$2),
                    ),
                    if (item.cancelReason != null) ...[
                      const SizedBox(height: 6),
                      Text(item.cancelReason!),
                    ],
                    const SizedBox(height: 10),
                    if (!item.isCancelled &&
                        item.attendanceStatus != 'Absent' &&
                        (item.attendanceStatus == 'Present' ||
                            item.endTime.isAfter(DateTime.now())))
                      AppButton(
                        label: l10n.studentPaymentsOpen,
                        icon: Icons.account_balance_wallet_outlined,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => context.push(
                          AppRouter.kStudentPayments.replaceFirst(
                            ':sessionId',
                            Uri.encodeComponent(item.sessionId),
                          ),
                        ),
                      ),
                    if (item.attachments.isNotEmpty) ...[
                      const Divider(height: 20),
                      Text(
                        l10n.studentTimelineAttachments,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      ...item.attachments.map(
                        (file) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.attach_file),
                          title: Text(
                            file.caption?.trim().isNotEmpty == true
                                ? file.caption!
                                : file.fileName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
          if (state.hasMore)
            TextButton(
              onPressed: state.loadingMore
                  ? null
                  : () => context.read<StudentTimelineCubit>().load(
                      nextPage: true,
                    ),
              child: state.loadingMore
                  ? const CircularProgressIndicator()
                  : Text(l10n.sessionContentLoadMore),
            ),
        ],
      );
    },
  );
}
