import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/routing/app_router.dart';
import 'package:smart_teacher_erp/core/utils/app_locale_controller.dart';
import 'package:smart_teacher_erp/core/utils/session_manager.dart';
import 'package:smart_teacher_erp/core/widgets/app_role_shell.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_language_selector.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/home/presentation/role_dashboard_page.dart';
import 'package:smart_teacher_erp/features/home/presentation/role_home_kind.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_cubit.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_switcher_sheet.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'package:smart_teacher_erp/features/auth/domain/repositories/auth_repository.dart';
import 'package:smart_teacher_erp/features/administration/presentation/administration_cubit.dart';
import 'package:smart_teacher_erp/features/administration/presentation/administration_directory_tab.dart';
import 'package:smart_teacher_erp/features/administration/presentation/administration_requests_tab.dart';
import 'package:smart_teacher_erp/features/administration/domain/administration_models.dart';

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
    if (kind != RoleHomeKind.administrator) return workspace;
    return BlocProvider(
      create: (_) => getIt<AdministrationCubit>()..loadTeacherRequests(),
      child: workspace,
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
      onLocaleSelected: (locale) =>
          unawaited(localeController.setLocale(locale)),
      destinations: destinations,
      bodyBuilder: (context, selectedIndex, onSelect) =>
          BlocBuilder<WorkspaceCubit, WorkspaceState>(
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
        onNotificationsTap: () =>
            _showNotificationSummary(context, state.unreadCount),
      );
    }
    if (selectedIndex == destinations.length - 1) {
      final localeController = getIt<AppLocaleController>();
      return _MoreSettingsPage(
        kind: kind,
        locale: localeController.locale,
        onLocaleSelected: (locale) =>
            unawaited(localeController.setLocale(locale)),
        onWorkspaceTap: (activeId) =>
            _showWorkspaceSheet(context, state, activeId),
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
          teachers: state.teachers,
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

  void _showNotificationSummary(BuildContext context, int? unreadCount) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ListTile(
            leading: const Icon(Icons.notifications_active_outlined),
            title: Text(l10n.notifications),
            subtitle: Text(
              unreadCount?.toString() ?? l10n.notificationsUnavailable,
            ),
          ),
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
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 16, 24),
      children: [
        Text(strings.more, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 5),
        Text(
          isOwner
              ? strings.moreWorkspaceSettingsSubtitle
              : strings.moreDeviceSecuritySubtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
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
              icon: Icons.badge_outlined,
              title: strings.teacherProfileTitle,
              subtitle: strings.teacherProfileDescription,
              onTap: () => context.push(AppRouter.kTeacherProfile),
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
