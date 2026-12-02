import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_quick_action_grid.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/core/routing/app_router.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'student_dashboard_cubit.dart';
import 'student_identity_card.dart';
import 'student_no_membership_state.dart';
import 'student_schedule_widgets.dart';

class StudentDashboardPanel extends StatelessWidget {
  const StudentDashboardPanel({
    super.key,
    required this.studentId,
    required this.onSelect,
    required this.onCard,
  });

  final String studentId;
  final ValueChanged<int> onSelect;
  final VoidCallback onCard;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<StudentDashboardCubit, StudentDashboardState>(
        builder: (context, state) {
          final l10n = AppLocalizations.of(context)!;
          if (state.loading) return const _StudentDashboardLoading();
          if (state.noMembership) return const StudentNoMembershipState();
          final data = state.data;
          if (data == null) {
            return AppErrorState(
              message: l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () =>
                  context.read<StudentDashboardCubit>().load(studentId),
            );
          }
          return _StudentDashboardContent(
            data: data,
            onSelect: onSelect,
            onCard: onCard,
          );
        },
      );
}

class _StudentDashboardContent extends StatelessWidget {
  const _StudentDashboardContent({
    required this.data,
    required this.onSelect,
    required this.onCard,
  });

  final StudentDashboardData data;
  final ValueChanged<int> onSelect;
  final VoidCallback onCard;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final active = _activeSession(data.todaySessions);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StudentIdentityCard(card: data.card, isOffline: data.isOffline),
        const SizedBox(height: 16),
        AppQuickActionGrid(
          padding: EdgeInsets.zero,
          actions: [
            AppQuickAction(
              label: l10n.studentSchedule,
              icon: Icons.calendar_month_outlined,
              onPressed: () => onSelect(1),
            ),
            AppQuickAction(
              label: l10n.studentCard,
              icon: Icons.badge_outlined,
              onPressed: onCard,
            ),
            AppQuickAction(
              label: l10n.attendance,
              icon: Icons.qr_code_scanner_rounded,
              onPressed: () => onSelect(2),
            ),
            AppQuickAction(
              label: l10n.studentEnrollments,
              icon: Icons.school_outlined,
              onPressed: () => context.push(AppRouter.kMyEnrollments),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(l10n.studentTodaySchedule, style: theme.textTheme.titleLarge),
        const SizedBox(height: 10),
        if (active != null)
          StudentSessionCountdown(session: active)
        else if (data.todaySessions.isEmpty && data.todaySlots.isEmpty)
          AppCard(child: Text(l10n.studentNoSessionsToday))
        else if (data.todaySessions.isNotEmpty) ...[
          for (final session in data.todaySessions)
            StudentSessionTile(session: session),
        ] else ...[
          for (final slot in data.todaySlots) StudentWeeklySlotTile(slot: slot),
        ],
      ],
    );
  }

  StudentTodaySession? _activeSession(List<StudentTodaySession> sessions) {
    final now = DateTime.now();
    for (final session in sessions) {
      if (!now.isBefore(session.startTime) && now.isBefore(session.endTime)) {
        return session;
      }
    }
    return null;
  }
}

class _StudentDashboardLoading extends StatelessWidget {
  const _StudentDashboardLoading();

  @override
  Widget build(BuildContext context) => const Column(
    children: [
      AppCard(child: SizedBox(height: 64)),
      SizedBox(height: 12),
      AppCard(child: SizedBox(height: 150)),
      SizedBox(height: 20),
      AppCard(child: SizedBox(height: 180)),
    ],
  );
}
