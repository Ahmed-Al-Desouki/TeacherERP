import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/theme/app_colors.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/routing/app_router.dart';
import 'package:smart_teacher_erp/core/utils/session_manager.dart';
import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/shimmer_loading.dart';
import 'package:smart_teacher_erp/features/home/presentation/role_home_kind.dart';
import 'package:smart_teacher_erp/features/home/presentation/widgets/signature_dashboard_widgets.dart';
import 'package:smart_teacher_erp/features/home/presentation/widgets/dashboard_center_filter.dart';
import 'package:smart_teacher_erp/features/home/presentation/widgets/admin_executive_finance_summary.dart';
import 'package:smart_teacher_erp/features/home/presentation/widgets/staff_session_spotlight.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_dashboard_panel.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_dashboard_cubit.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_cubit.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class RoleDashboardPage extends StatelessWidget {
  const RoleDashboardPage({
    super.key,
    required this.kind,
    required this.roleTitle,
    required this.state,
    required this.onSelect,
    required this.onWorkspaceTap,
    required this.onNotificationsTap,
  });

  final RoleHomeKind kind;
  final String roleTitle;
  final WorkspaceState state;
  final ValueChanged<int> onSelect;
  final ValueChanged<String?> onWorkspaceTap;
  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final studentDashboardState = kind == RoleHomeKind.tenantStudent
        ? context.watch<StudentDashboardCubit>().state
        : null;
    final studentOffline =
        kind == RoleHomeKind.tenantStudent &&
        (state.isOffline ||
            studentDashboardState?.offlineUnavailable == true ||
            studentDashboardState?.data?.isOffline == true);
    final owner = kind == RoleHomeKind.tenantOwner;
    final session = getIt<SessionManager>().activeWorkspaceId;
    final hasSubtitle = !owner;
    final heroHeight = SignatureDashboardHeader.heroHeight(
      context,
      hasSubtitle: hasSubtitle,
    );
    final contentTop = SignatureDashboardHeader.contentTop(
      context,
      hasSubtitle: hasSubtitle,
    );
    // The hero is drawn first and the content is laid over its lower part, so
    // the spotlight card floats inside the curved blue header.
    return Stack(
      fit: StackFit.passthrough,
      children: [
        PositionedDirectional(
          top: 0,
          start: 0,
          end: 0,
          child: FutureBuilder<String?>(
            future: session,
            builder: (context, snapshot) {
              final selected = _findTeacher(state.teachers, snapshot.data);
              return SignatureDashboardHeader(
                greeting: l10n.dashboardGreeting,
                title: owner ? l10n.teacherDashboardTitle : l10n.dashboardBrand,
                subtitle: owner ? null : roleTitle,
                workspaceName: selected?.name ?? roleTitle,
                unreadCount: state.unreadCount ?? 0,
                workspaceTooltip: l10n.workspaceSwitch,
                notificationsTooltip: l10n.notifications,
                onWorkspaceTap: () => onWorkspaceTap(snapshot.data),
                onNotificationsTap: onNotificationsTap,
                notificationsEnabled: !studentOffline,
                onNotificationsUnavailable: () => showAppSnackBar(
                  context,
                  message: l10n.studentOfflineActionsDisabled,
                ),
              );
            },
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: heroHeight + 24),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16, contentTop, 16, 24),
            child: kind == RoleHomeKind.tenantStudent
                ? _dashboardContent(context, false)
                : state.status == WorkspaceLoadStatus.loading
                ? _loadingContent()
                : state.status == WorkspaceLoadStatus.failure
                ? AppErrorState(
                    message: state.message ?? l10n.authGenericError,
                    retryLabel: l10n.workspaceRetry,
                    onRetry: () => context.read<WorkspaceCubit>().load(
                      administrator: kind == RoleHomeKind.administrator,
                      teacherDashboardEnabled: owner,
                      tenantWorkspaceEnabled:
                          kind != RoleHomeKind.administrator,
                    ),
                  )
                : _dashboardContent(context, owner),
          ),
        ),
      ],
    );
  }

  Widget _dashboardContent(BuildContext context, bool owner) {
    final l10n = AppLocalizations.of(context)!;
    final dashboard = state.dashboard;
    if (owner && dashboard == null) {
      return AppEmptyState(
        title: l10n.workspaceSwitch,
        description: l10n.workspaceSelectBeforeDashboard,
        icon: Icons.workspaces_outline,
        actionLabel: l10n.workspaceSwitch,
        onAction: () => onWorkspaceTap(null),
      );
    }
    if (state.workspaceSelectionRequired &&
        kind != RoleHomeKind.tenantStudent) {
      return AppEmptyState(
        title: l10n.workspaceSwitch,
        description: l10n.workspaceSelectBeforeDashboard,
        icon: Icons.workspaces_outline,
        actionLabel: l10n.workspaceSwitch,
        onAction: () => onWorkspaceTap(null),
      );
    }
    final featuredOwnerSession = owner
        ? _featuredOwnerSession(dashboard!.upcomingSessions)
        : null;
    final subtitle = owner
        ? featuredOwnerSession == null
              ? l10n.noUpcomingSessions
              : '${featuredOwnerSession.groupName} · ${l10n.sessionScheduleTime(AppFormatters.time(featuredOwnerSession.startTimeUtc.toLocal(), locale: Localizations.localeOf(context)), AppFormatters.time(featuredOwnerSession.endTimeUtc.toLocal(), locale: Localizations.localeOf(context)))}'
        : kind == RoleHomeKind.administrator
        ? l10n.pendingTeacherRequests
        : kind == RoleHomeKind.tenantStaff
        ? l10n.assistantDashboardUnavailable
        : l10n.studentDashboardUnavailable;
    final labels = owner
        ? <(String, String, IconData, Color)>[
            (
              'activeGroups',
              l10n.activeGroups,
              Icons.groups_outlined,
              Theme.of(context).colorScheme.primary,
            ),
            (
              'activeStudents',
              l10n.activeStudents,
              Icons.school_outlined,
              Theme.of(context).colorScheme.secondary,
            ),
            (
              'pendingEnrollmentRequests',
              l10n.pendingEnrollments,
              Icons.person_add_alt_1_outlined,
              AppColors.amberAccent,
            ),
            (
              'monthlyCollection',
              l10n.collectedThisMonth,
              Icons.payments_outlined,
              AppColors.amberAccent,
            ),
          ]
        : <(String, String, IconData, Color)>[
            (
              'activeTeachers',
              l10n.teachers,
              Icons.school_outlined,
              Theme.of(context).colorScheme.primary,
            ),
            (
              'activeStudents',
              l10n.activeStudents,
              Icons.groups_outlined,
              Theme.of(context).colorScheme.secondary,
            ),
            (
              'centers',
              l10n.centers,
              Icons.apartment_outlined,
              AppColors.amberAccent,
            ),
            (
              'pendingCenterJoinRequests',
              l10n.pendingCenterJoinRequests,
              Icons.how_to_reg_outlined,
              Theme.of(context).colorScheme.error,
            ),
          ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (kind != RoleHomeKind.tenantStudent) ...[
          DashboardSpotlight(
            title: owner
                ? l10n.upcomingSessions
                : kind == RoleHomeKind.administrator
                ? l10n.administratorDashboardTitle
                : roleTitle,
            subtitle: subtitle,
            actionLabel: owner || kind == RoleHomeKind.tenantStaff
                ? l10n.openAttendanceQr
                : l10n.requests,
            live:
                owner &&
                featuredOwnerSession != null &&
                !DateTime.now().toUtc().isBefore(
                  featuredOwnerSession.startTimeUtc,
                ) &&
                DateTime.now().toUtc().isBefore(
                  featuredOwnerSession.endTimeUtc,
                ),
            onPressed: () =>
                onSelect(kind == RoleHomeKind.administrator ? 3 : 2),
          ),
          const SizedBox(height: 12),
        ],
        if (kind == RoleHomeKind.administrator && dashboard != null) ...[
          Text(
            DateFormat.yMMMM(
              Localizations.localeOf(context).toLanguageTag(),
            ).format(
              DateTime(
                dashboard.periodYear ?? DateTime.now().year,
                dashboard.periodMonth ?? DateTime.now().month,
              ),
            ),
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (owner && state.centers.length > 1) ...[
          DashboardCenterFilter(
            centers: state.centers,
            selectedCenterId: state.selectedCenterId,
            loading: state.centerFilterLoading,
            errorMessage: state.centerFilterError,
            onSelected: context.read<WorkspaceCubit>().selectCenter,
          ),
          const SizedBox(height: 12),
        ],
        if (kind == RoleHomeKind.tenantStudent)
          StudentDashboardPanel(
            studentId: getIt<SessionManager>().userId,
            onSelect: onSelect,
            onCard: () => onSelect(3),
            onReconnect: () => context.read<WorkspaceCubit>().load(
              administrator: false,
              teacherDashboardEnabled: false,
              tenantWorkspaceEnabled: true,
            ),
          )
        else if (kind == RoleHomeKind.tenantStaff)
          StaffSessionSpotlight(onOpenAttendance: () => onSelect(2))
        else ...[
          DashboardMetricGrid(
            metrics: dashboard!.metrics,
            labels: labels,
            collectedAmount: dashboard.collectedAmount,
          ),
          if (owner) ...[
            const SizedBox(height: 16),
            OwnerMoneyStrip(dashboard: dashboard),
          ] else if (kind == RoleHomeKind.administrator) ...[
            const SizedBox(height: 16),
            AdminExecutiveFinanceSummary(
              dashboard: dashboard,
              onOpenPaymobReviews: () => context.push(
                Uri(
                  path: AppRouter.kAdministrationFinance,
                  queryParameters: const {'tab': 'paymob'},
                ).toString(),
              ),
            ),
          ] else ...[
            const SizedBox(height: 16),
            _adminQuickActions(context, dashboard.metrics),
          ],
        ],
      ],
    );
  }

  UpcomingSession? _featuredOwnerSession(List<UpcomingSession> sessions) {
    if (sessions.isEmpty) return null;
    final now = DateTime.now().toUtc();
    final ordered = [...sessions]
      ..sort((left, right) => left.startTimeUtc.compareTo(right.startTimeUtc));
    for (final session in ordered) {
      if (!now.isBefore(session.startTimeUtc) &&
          now.isBefore(session.endTimeUtc)) {
        return session;
      }
    }
    final soonLimit = now.add(const Duration(hours: 1));
    for (final session in ordered) {
      if (!session.startTimeUtc.isBefore(now) &&
          !session.startTimeUtc.isAfter(soonLimit)) {
        return session;
      }
    }
    return ordered.first;
  }

  Widget _adminQuickActions(BuildContext context, Map<String, double> metrics) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      onTap: () => onSelect(3),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              Icons.fact_check_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              l10n.pendingTeacherRequests,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          Text(
            '${metrics['pendingTeacherRequests'] ?? 0}',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }

  Widget _loadingContent() => Column(
    children: [
      const ShimmerLoading.rectangular(height: 140),
      const SizedBox(height: 16),
      for (var index = 0; index < 4; index++) ...[
        const ShimmerLoading.rectangular(height: 92),
        const SizedBox(height: 12),
      ],
    ],
  );

  TeacherWorkspace? _findTeacher(List<TeacherWorkspace> teachers, String? id) {
    for (final teacher in teachers) {
      if (teacher.id == id) return teacher;
    }
    return teachers.length == 1 ? teachers.first : null;
  }
}
