import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_quick_action_grid.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/core/widgets/shimmer_loading.dart';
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
    required this.onReconnect,
  });

  final String studentId;
  final ValueChanged<int> onSelect;
  final VoidCallback onCard;
  final VoidCallback onReconnect;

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
              message: state.offlineUnavailable
                  ? l10n.studentOfflineNoSavedCard
                  : l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: onReconnect,
            );
          }
          return _StudentDashboardContent(
            data: data,
            onSelect: onSelect,
            onCard: onCard,
            onReconnect: onReconnect,
          );
        },
      );
}

class _StudentDashboardContent extends StatelessWidget {
  const _StudentDashboardContent({
    required this.data,
    required this.onSelect,
    required this.onCard,
    required this.onReconnect,
  });

  final StudentDashboardData data;
  final ValueChanged<int> onSelect;
  final VoidCallback onCard;
  final VoidCallback onReconnect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final active = _activeSession(data.todaySessions);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StudentIdentityCard(card: data.card, isOffline: data.isOffline),
        if (data.isOffline) ...[
          const SizedBox(height: 12),
          _StudentOfflineNotice(
            message: l10n.studentOfflineActionsDisabled,
            onReconnect: onReconnect,
          ),
        ],
        const SizedBox(height: 16),
        if (!data.isOffline)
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

class _StudentOfflineNotice extends StatelessWidget {
  const _StudentOfflineNotice({
    required this.message,
    required this.onReconnect,
  });

  final String message;
  final VoidCallback onReconnect;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      color: colors.tertiaryContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.wifi_off_rounded, color: colors.onTertiaryContainer),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.onTertiaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: onReconnect,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(AppLocalizations.of(context)!.studentRetryConnection),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudentDashboardLoading extends StatelessWidget {
  const _StudentDashboardLoading();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: AspectRatio(
              aspectRatio: 2.1,
              child: AppCard(
                child: Row(
                  children: [
                    const ShimmerLoading.circular(width: 62, height: 62),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const _StudentSkeletonBar(width: 150, height: 18),
                          const SizedBox(height: 10),
                          const _StudentSkeletonBar(width: 110, height: 14),
                          const SizedBox(height: 12),
                          Wrap(
                            alignment: WrapAlignment.end,
                            spacing: 8,
                            children: const [
                              _StudentSkeletonBar(width: 72, height: 24),
                              _StudentSkeletonBar(width: 78, height: 24),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          itemCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, index) => AppCard(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _StudentSkeletonBar(width: 52, height: 52),
                const SizedBox(height: 12),
                _StudentSkeletonBar(width: index.isEven ? 92 : 112, height: 14),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: _StudentSkeletonBar(width: 168, height: 22),
        ),
        const SizedBox(height: 12),
        for (var index = 0; index < 2; index++) ...[
          AppCard(
            child: Row(
              children: [
                const _StudentSkeletonBar(width: 38, height: 38),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _StudentSkeletonBar(height: 16),
                      SizedBox(height: 8),
                      _StudentSkeletonBar(width: 124, height: 12),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                const _StudentSkeletonBar(width: 54, height: 16),
              ],
            ),
          ),
          if (index == 0) const SizedBox(height: 10),
        ],
      ],
    ),
  );
}

class _StudentSkeletonBar extends StatelessWidget {
  const _StudentSkeletonBar({
    this.width = double.infinity,
    required this.height,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(height / 2),
    child: ShimmerLoading.rectangular(width: width, height: height),
  );
}
