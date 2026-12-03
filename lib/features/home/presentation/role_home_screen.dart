import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/routing/app_router.dart';
import 'package:smart_teacher_erp/core/utils/app_locale_controller.dart';
import 'package:smart_teacher_erp/core/utils/session_manager.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_role_shell.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_language_selector.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/home/presentation/role_dashboard_page.dart';
import 'package:smart_teacher_erp/features/home/presentation/role_home_kind.dart';
import 'package:smart_teacher_erp/features/home/presentation/student_workspace_selection.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_cubit.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_switcher_sheet.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'package:smart_teacher_erp/features/auth/domain/repositories/auth_repository.dart';
import 'package:smart_teacher_erp/features/administration/presentation/administration_cubit.dart';
import 'package:smart_teacher_erp/features/administration/presentation/administration_directory_tab.dart';
import 'package:smart_teacher_erp/features/administration/presentation/administration_requests_tab.dart';
import 'package:smart_teacher_erp/features/administration/domain/administration_models.dart';
import 'package:smart_teacher_erp/features/groups_students/presentation/groups_students_cubit.dart';
import 'package:smart_teacher_erp/features/groups_students/presentation/groups_students_hub_screen.dart';
import 'package:smart_teacher_erp/features/attendance/presentation/attendance_scanner_screen.dart';
import 'package:smart_teacher_erp/features/attendance/presentation/student_attendance_scanner_screen.dart';
import 'package:smart_teacher_erp/features/group_admins/presentation/group_admin_cubit.dart';
import 'package:smart_teacher_erp/features/schedule/presentation/schedule_cubit.dart';
import 'package:smart_teacher_erp/features/schedule/presentation/schedule_management_screen.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_dashboard_cubit.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_no_membership_state.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_schedule_page.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_identity_card_page.dart';
import 'package:smart_teacher_erp/features/account_settings/presentation/account_connectivity_cubit.dart';
import 'package:smart_teacher_erp/features/account_settings/presentation/account_connectivity_card.dart';

export 'role_home_kind.dart';

class RoleHomeScreen extends StatelessWidget {
  const RoleHomeScreen({super.key, required this.kind});

  final RoleHomeKind kind;

  @override
  Widget build(BuildContext context) {
    final workspace = BlocProvider(
      create: (_) => getIt<WorkspaceCubit>()
        ..load(
          administrator: kind == RoleHomeKind.administrator,
          teacherDashboardEnabled: kind == RoleHomeKind.tenantOwner,
          tenantWorkspaceEnabled: kind != RoleHomeKind.administrator,
        ),
      child: _RoleHomeContent(kind: kind),
    );
    final groupStudents = BlocProvider(
      create: (_) => getIt<GroupsStudentsCubit>(),
      child: workspace,
    );
    final roleProviders = kind == RoleHomeKind.tenantStaff
        ? BlocProvider(
            create: (_) => getIt<ScheduleCubit>()..loadDashboardSessions(),
            child: groupStudents,
          )
        : groupStudents;
    if (kind == RoleHomeKind.tenantStudent) {
      return BlocProvider(
        create: (_) => getIt<StudentDashboardCubit>(),
        child: roleProviders,
      );
    }
    if (kind != RoleHomeKind.administrator) return roleProviders;
    return BlocProvider(
      create: (_) => getIt<AdministrationCubit>()..loadTeacherRequests(),
      child: roleProviders,
    );
  }
}

class _RoleHomeContent extends StatelessWidget {
  const _RoleHomeContent({required this.kind});
  final RoleHomeKind kind;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeController = getIt<AppLocaleController>();
    final destinations = _destinations(l10n);
    return AppRoleShell(
      appName: l10n.appName,
      roleTitle: _title(l10n),
      locale: localeController.locale,
      languageTooltip: l10n.language,
      sessionsTooltip: l10n.sessionsTitle,
      onSessionsPressed: () => context.push(AppRouter.kSessions),
      passwordTooltip: l10n.passwordChangeTitle,
      onPasswordPressed: () => context.push(AppRouter.kPasswordSettings),
      destinationEnabled: kind == RoleHomeKind.tenantStudent
          ? (index) {
              final dashboardState = context
                  .read<StudentDashboardCubit>()
                  .state;
              final isOffline =
                  context.read<WorkspaceCubit>().state.isOffline ||
                  dashboardState.offlineUnavailable ||
                  (dashboardState.data?.isOffline ?? false);
              return !isOffline || index == 0;
            }
          : null,
      onDisabledDestinationTap: kind == RoleHomeKind.tenantStudent
          ? () => showAppSnackBar(
              context,
              message: l10n.studentOfflineActionsDisabled,
            )
          : null,
      onLocaleSelected: (locale) =>
          unawaited(localeController.setLocale(locale)),
      destinations: destinations,
      selfScrollingIndexes: switch (kind) {
        RoleHomeKind.administrator => const {1, 2, 3},
        RoleHomeKind.tenantOwner ||
        RoleHomeKind.tenantStaff => {1, destinations.length - 2},
        RoleHomeKind.tenantStudent => const {},
      },
      bodyBuilder: (context, selectedIndex, onSelect) =>
          BlocConsumer<WorkspaceCubit, WorkspaceState>(
            listenWhen: (previous, current) =>
                kind == RoleHomeKind.tenantStudent &&
                previous.status != WorkspaceLoadStatus.success &&
                current.status == WorkspaceLoadStatus.success,
            listener: (context, state) async {
              if (state.workspaceSelectionRequired) return;
              final studentWorkspaces = state.teachers
                  .where(
                    (workspace) =>
                        workspace.role.toLowerCase() == 'student' &&
                        workspace.membershipStatus.toLowerCase() == 'active' &&
                        workspace.status.toLowerCase() == 'active',
                  )
                  .toList(growable: false);
              final activeId = await getIt<SessionManager>().activeWorkspaceId;
              if (!context.mounted) return;
              if (state.isOffline && activeId != null) {
                await context.read<StudentDashboardCubit>().load(
                  getIt<SessionManager>().userId,
                  offlineOnly: true,
                );
                return;
              }
              if (studentWorkspaces.isEmpty) {
                context.read<StudentDashboardCubit>().setNoMembership();
                return;
              }
              if (!studentWorkspaces.any(
                (workspace) => workspace.id == activeId,
              )) {
                context.read<StudentDashboardCubit>().setNoMembership();
                return;
              }
              await context.read<StudentDashboardCubit>().load(
                getIt<SessionManager>().userId,
                offlineOnly:
                    state.isOffline || getIt<SessionManager>().isOfflineSession,
              );
            },
            builder: (context, state) =>
                _page(context, state, selectedIndex, onSelect, destinations),
          ),
    );
  }

  Widget _page(
    BuildContext context,
    WorkspaceState state,
    int selectedIndex,
    ValueChanged<int> onSelect,
    List<AppRoleDestination> destinations,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (kind == RoleHomeKind.tenantStudent &&
        state.status == WorkspaceLoadStatus.failure) {
      return AppErrorState(
        message: state.message ?? l10n.authGenericError,
        retryLabel: l10n.workspaceRetry,
        onRetry: () => context.read<WorkspaceCubit>().load(
          administrator: false,
          teacherDashboardEnabled: false,
          tenantWorkspaceEnabled: true,
        ),
      );
    }
    if (kind == RoleHomeKind.tenantStudent &&
        (state.status == WorkspaceLoadStatus.success ||
            state.status == WorkspaceLoadStatus.loading)) {
      if (state.status == WorkspaceLoadStatus.loading &&
          state.teachers.isEmpty) {
        return const AppLoadingState();
      }
      final studentWorkspaces = state.teachers
          .where(
            (workspace) =>
                workspace.role.toLowerCase() == 'student' &&
                workspace.membershipStatus.toLowerCase() == 'active' &&
                workspace.status.toLowerCase() == 'active',
          )
          .toList(growable: false);
      if (studentWorkspaces.isEmpty) {
        return const StudentNoMembershipState();
      }
      if (state.workspaceSelectionRequired) {
        return StudentWorkspaceSelection(
          teachers: studentWorkspaces,
          isSelecting: state.status == WorkspaceLoadStatus.loading,
          onSelected: (teacher) =>
              context.read<WorkspaceCubit>().selectTeacher(teacher.id),
        );
      }
    }
    if (kind == RoleHomeKind.administrator) {
      if (selectedIndex == 1) {
        return const AdministrationDirectoryTab(
          mode: AdministrationDirectoryMode.teachers,
        );
      }
      if (selectedIndex == 2) {
        return const AdministrationDirectoryTab(
          mode: AdministrationDirectoryMode.centers,
        );
      }
      if (selectedIndex == 3) return const AdministrationRequestsTab();
    }
    if (selectedIndex == 0) {
      return RoleDashboardPage(
        kind: kind,
        roleTitle: _title(l10n),
        state: state,
        onSelect: onSelect,
        onWorkspaceTap: (activeId) =>
            _showWorkspaceSheet(context, state, activeId),
        onNotificationsTap: () => context.push(AppRouter.kNotifications),
      );
    }
    if (kind == RoleHomeKind.tenantStudent && selectedIndex == 1) {
      return StudentSchedulePage(studentId: getIt<SessionManager>().userId);
    }
    if (kind == RoleHomeKind.tenantStudent && selectedIndex == 3) {
      return StudentIdentityCardPage(studentId: getIt<SessionManager>().userId);
    }
    if ((kind == RoleHomeKind.tenantOwner ||
            kind == RoleHomeKind.tenantStaff) &&
        selectedIndex == 1) {
      return BlocProvider(
        create: (_) => getIt<ScheduleCubit>()..loadInitial(),
        child: ScheduleManagementScreen(
          canMoveSessions: kind == RoleHomeKind.tenantOwner,
        ),
      );
    }
    if ((kind == RoleHomeKind.tenantOwner ||
            kind == RoleHomeKind.tenantStaff) &&
        selectedIndex == 2) {
      return const AttendanceScannerScreen();
    }
    if (kind == RoleHomeKind.tenantStudent && selectedIndex == 2) {
      return BlocProvider(
        create: (_) => getIt<GroupAdminCubit>()..loadMyContext(),
        child: const StudentAttendanceScannerScreen(),
      );
    }
    if ((kind == RoleHomeKind.tenantOwner ||
            kind == RoleHomeKind.tenantStaff) &&
        selectedIndex == destinations.length - 2) {
      return const GroupsStudentsHubScreen();
    }
    if (selectedIndex == destinations.length - 1) {
      final localeController = getIt<AppLocaleController>();
      return BlocProvider<AccountConnectivityCubit>(
        create: (_) => getIt<AccountConnectivityCubit>()..check(),
        child: _MoreSettingsPage(
          kind: kind,
          locale: localeController.locale,
          onLocaleSelected: (locale) =>
              unawaited(localeController.setLocale(locale)),
          onWorkspaceTap: (activeId) =>
              _showWorkspaceSheet(context, state, activeId),
        ),
      );
    }
    final destination = destinations[selectedIndex];
    return Padding(
      padding: const EdgeInsets.all(24),
      child: AppEmptyState(
        title: destination.isPrimaryAction
            ? l10n.attendance
            : destination.label,
        description: l10n.sectionComingSoon,
        icon: destination.icon,
      ),
    );
  }

  void _showWorkspaceSheet(
    BuildContext context,
    WorkspaceState state,
    String? activeId,
  ) async {
    final selectedId =
        activeId ?? await getIt<SessionManager>().activeWorkspaceId;
    if (!context.mounted) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => FractionallySizedBox(
        heightFactor: .8,
        child: WorkspaceSwitcherSheet(
          teachers: kind == RoleHomeKind.tenantStudent
              ? state.teachers
                    .where((teacher) => teacher.role.toLowerCase() == 'student')
                    .toList(growable: false)
              : state.teachers,
          centers: state.centers,
          activeTeacherId: selectedId,
          onTeacherSelected: (TeacherWorkspace teacher) {
            Navigator.of(sheetContext).pop();
            context.read<WorkspaceCubit>().selectTeacher(teacher.id);
          },
        ),
      ),
    );
  }

  String _title(AppLocalizations l10n) => switch (kind) {
    RoleHomeKind.tenantOwner => l10n.teacherWorkspace,
    RoleHomeKind.tenantStaff => l10n.assistantWorkspace,
    RoleHomeKind.tenantStudent => l10n.studentWorkspace,
    RoleHomeKind.administrator => l10n.administratorWorkspace,
  };

  List<AppRoleDestination> _destinations(
    AppLocalizations l10n,
  ) => switch (kind) {
    RoleHomeKind.tenantOwner || RoleHomeKind.tenantStaff => [
      AppRoleDestination(
        label: l10n.home,
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
      ),
      AppRoleDestination(
        label: l10n.schedule,
        icon: Icons.calendar_month_outlined,
      ),
      AppRoleDestination(
        label: l10n.attendance,
        icon: Icons.qr_code_scanner_rounded,
        isPrimaryAction: true,
        badgeLabel: l10n.qrNavigationBadge,
      ),
      AppRoleDestination(label: l10n.students, icon: Icons.groups_outlined),
      AppRoleDestination(label: l10n.more, icon: Icons.more_horiz),
    ],
    RoleHomeKind.tenantStudent => [
      AppRoleDestination(label: l10n.home, icon: Icons.home_outlined),
      AppRoleDestination(
        label: l10n.studentSchedule,
        icon: Icons.calendar_month_outlined,
      ),
      AppRoleDestination(
        label: l10n.attendance,
        icon: Icons.qr_code_rounded,
        isPrimaryAction: true,
        badgeLabel: l10n.qrNavigationBadge,
      ),
      AppRoleDestination(label: l10n.studentCard, icon: Icons.badge_outlined),
      AppRoleDestination(label: l10n.more, icon: Icons.more_horiz),
    ],
    RoleHomeKind.administrator => [
      AppRoleDestination(label: l10n.home, icon: Icons.home_outlined),
      AppRoleDestination(label: l10n.teachers, icon: Icons.school_outlined),
      AppRoleDestination(label: l10n.centers, icon: Icons.apartment_outlined),
      AppRoleDestination(label: l10n.requests, icon: Icons.assignment_outlined),
      AppRoleDestination(label: l10n.more, icon: Icons.more_horiz),
    ],
  };
}

class _MoreSettingsPage extends StatelessWidget {
  const _MoreSettingsPage({
    required this.kind,
    required this.locale,
    required this.onLocaleSelected,
    required this.onWorkspaceTap,
  });

  final RoleHomeKind kind;
  final Locale locale;
  final ValueChanged<Locale> onLocaleSelected;
  final ValueChanged<String?> onWorkspaceTap;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final isOwner = kind == RoleHomeKind.tenantOwner;
    final canViewCenters = isOwner || kind == RoleHomeKind.tenantStaff;
    return LayoutBuilder(
      builder: (context, constraints) {
        // On phones this page is the whole shell body and needs its own
        // scrollable viewport. Tablet/desktop already place it in the shell's
        // outer scroll view, where the content height is unbounded.
        final hasBoundedHeight = constraints.hasBoundedHeight;
        return ListView(
          shrinkWrap: !hasBoundedHeight,
          physics: hasBoundedHeight
              ? null
              : const NeverScrollableScrollPhysics(),
          padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 16, 24),
          children: [
            Text(
              strings.more,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 5),
            Text(
              isOwner
                  ? strings.moreWorkspaceSettingsSubtitle
                  : strings.moreDeviceSecuritySubtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            const AccountConnectivityCard(),
            if (isOwner || kind == RoleHomeKind.tenantStaff) ...[
              const SizedBox(height: 20),
              _MoreSectionTitle(title: strings.moreWorkspaceSection),
              const SizedBox(height: 8),
              _MoreNavigationCard(
                icon: Icons.swap_horiz_rounded,
                title: strings.teacherSpaces,
                subtitle: strings.moreWorkspaceSwitchSubtitle,
                onTap: () => onWorkspaceTap(null),
              ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.qr_code_scanner_rounded,
                  title: strings.teacherRequestScannerTitle,
                  subtitle: strings.teacherRequestScannerSubtitle,
                  onTap: () => context.push(AppRouter.kTeacherRequestScanner),
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.badge_outlined,
                  title: strings.teacherProfileTitle,
                  subtitle: strings.teacherProfileDescription,
                  onTap: () async {
                    await context.push(AppRouter.kTeacherProfile);
                    if (context.mounted) {
                      await context.read<WorkspaceCubit>().refreshTeachers();
                    }
                  },
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.tune_rounded,
                  title: strings.moreWorkspaceSettings,
                  subtitle: strings.moreWorkspaceSettingsSubtitle,
                  onTap: () => context.push(AppRouter.kWorkspaceSettings),
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.groups_2_outlined,
                  title: strings.moreAssistantTeam,
                  subtitle: strings.moreAssistantTeamSubtitle,
                  onTap: () => context.push(AppRouter.kAssistantTeam),
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.qr_code_2_rounded,
                  title: strings.moreAttendanceSettings,
                  subtitle: strings.moreAttendanceSettingsSubtitle,
                  onTap: () => context.push(AppRouter.kAttendanceSettings),
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.receipt_long_outlined,
                  title: strings.pendingReceiptReviews,
                  subtitle: strings.studentPaymentReceipt,
                  onTap: () => context.push(AppRouter.kReceiptApprovals),
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.account_balance_wallet_outlined,
                  title: strings.financeInstaPaySettingsTitle,
                  subtitle: strings.financeInstaPaySettingsDescription,
                  onTap: () => context.push(AppRouter.kInstaPaySettings),
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.analytics_outlined,
                  title: strings.teacherFinanceTitle,
                  subtitle: strings.teacherFinanceCollectionsTab,
                  onTap: () => context.push(AppRouter.kTeacherFinance),
                ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.history_rounded,
                  title: strings.auditTitle,
                  subtitle: strings.auditSubtitle,
                  onTap: () => context.push(AppRouter.kAuditLog),
                ),
              _MoreNavigationCard(
                icon: Icons.fact_check_outlined,
                title: strings.compensationReviewTitle,
                subtitle: strings.compensationReviewSubtitle,
                onTap: () => context.push(AppRouter.kCompensationReview),
              ),
              if (isOwner)
                _MoreNavigationCard(
                  icon: Icons.assignment_ind_outlined,
                  title: strings.groupAdminRequestsTitle,
                  subtitle: strings.groupAdminRequestsSubtitle,
                  onTap: () => context.push(AppRouter.kGroupAdminRequests),
                ),
              if (canViewCenters)
                _MoreNavigationCard(
                  icon: Icons.apartment_outlined,
                  title: strings.moreCenters,
                  subtitle: strings.moreCentersSubtitle,
                  onTap: () async {
                    await context.push(AppRouter.kCenters);
                    if (context.mounted) {
                      await context.read<WorkspaceCubit>().refreshCenters();
                    }
                  },
                ),
              _MoreNavigationCard(
                icon: Icons.assignment_ind_outlined,
                title: strings.enrollmentStaffRequests,
                subtitle: strings.enrollmentSubtitle,
                onTap: () => context.push(AppRouter.kEnrollmentRequests),
              ),
            ],
            if (kind == RoleHomeKind.administrator) ...[
              const SizedBox(height: 20),
              _MoreSectionTitle(title: strings.adminFinanceTitle),
              const SizedBox(height: 8),
              _MoreNavigationCard(
                icon: Icons.account_balance_outlined,
                title: strings.adminFinanceTitle,
                subtitle: strings.adminFinanceCommissionsTab,
                onTap: () => context.push(AppRouter.kAdministrationFinance),
              ),
            ],
            if (kind == RoleHomeKind.tenantStudent) ...[
              const SizedBox(height: 20),
              _MoreSectionTitle(title: strings.directoryTitle),
              const SizedBox(height: 8),
              _MoreNavigationCard(
                icon: Icons.search_rounded,
                title: strings.teacherDirectoryBrowse,
                subtitle: strings.directorySubtitle,
                onTap: () => context.push(AppRouter.kDirectory),
              ),
              const SizedBox(height: 12),
              _MoreSectionTitle(title: strings.enrollmentTitle),
              const SizedBox(height: 8),
              _MoreNavigationCard(
                icon: Icons.school_outlined,
                title: strings.enrollmentMyRequests,
                subtitle: strings.enrollmentSubtitle,
                onTap: () => context.push(AppRouter.kMyEnrollments),
              ),
            ],
            const SizedBox(height: 20),
            _MoreSectionTitle(title: strings.moreSecuritySection),
            const SizedBox(height: 8),
            _MoreNavigationCard(
              icon: Icons.devices_outlined,
              title: strings.moreDeviceSecurity,
              subtitle: strings.moreDeviceSecuritySubtitle,
              onTap: () => context.push(AppRouter.kSessions),
            ),
            const SizedBox(height: 20),
            _MoreSectionTitle(title: strings.moreAccountSection),
            const SizedBox(height: 8),
            _MoreNavigationCard(
              icon: Icons.lock_outline_rounded,
              title: strings.passwordChangeTitle,
              subtitle: strings.morePasswordSubtitle,
              onTap: () => context.push(AppRouter.kPasswordSettings),
            ),
            _MoreNavigationCard(
              icon: Icons.logout_rounded,
              title: strings.moreLogout,
              subtitle: strings.logoutConfirmBody,
              isDestructive: true,
              onTap: () => _confirmLogout(context),
            ),
            const SizedBox(height: 8),
            AppCard(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 8, 4),
              child: Row(
                children: [
                  const _MoreIconBadge(icon: Icons.language_rounded),
                  const SizedBox(width: 12),
                  Expanded(child: Text(strings.language)),
                  AppLanguageSelector(
                    locale: locale,
                    tooltip: strings.language,
                    onSelected: onLocaleSelected,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.logoutConfirmTitle),
        content: Text(strings.logoutConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(strings.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(strings.logoutConfirmAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final result = await getIt<AuthRepository>().logout();
    result.fold(
      (_) {
        if (context.mounted) context.go(AppRouter.kLogin);
      },
      (_) {
        if (context.mounted) context.go(AppRouter.kLogin);
      },
    );
  }
}

class _MoreSectionTitle extends StatelessWidget {
  const _MoreSectionTitle({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 4, bottom: 2),
    child: Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _MoreNavigationCard extends StatelessWidget {
  const _MoreNavigationCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isDestructive
        ? theme.colorScheme.error
        : theme.colorScheme.primary;
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: AppCard(
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 12),
          child: Row(
            children: [
              _MoreIconBadge(icon: icon, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoreIconBadge extends StatelessWidget {
  const _MoreIconBadge({required this.icon, this.color});
  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: iconColor.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: iconColor),
    );
  }
}
