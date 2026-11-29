import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/utils/app_locale_controller.dart';
import 'package:smart_teacher_erp/core/widgets/app_role_shell.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/core/routing/app_router.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

enum RoleHomeKind { tenantOwner, tenantStaff, tenantStudent, administrator }

class RoleHomeScreen extends StatelessWidget {
  const RoleHomeScreen({super.key, required this.kind});

  final RoleHomeKind kind;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeController = getIt<AppLocaleController>();
    final roleTitle = switch (kind) {
      RoleHomeKind.tenantOwner => l10n.teacherWorkspace,
      RoleHomeKind.tenantStaff => l10n.assistantWorkspace,
      RoleHomeKind.tenantStudent => l10n.studentWorkspace,
      RoleHomeKind.administrator => l10n.administratorWorkspace,
    };
    final destinations = _destinations(l10n);

    return AppRoleShell(
      appName: l10n.appName,
      roleTitle: roleTitle,
      locale: localeController.locale,
      languageTooltip: l10n.language,
      sessionsTooltip: l10n.sessionsTitle,
      onSessionsPressed: () => context.push(AppRouter.kSessions),
      passwordTooltip: l10n.passwordChangeTitle,
      onPasswordPressed: () => context.push(AppRouter.kPasswordSettings),
      onLocaleSelected: (locale) =>
          unawaited(localeController.setLocale(locale)),
      destinations: destinations,
      bodyBuilder: (context, selectedIndex) => _body(
        context,
        selectedIndex,
        destinations[selectedIndex],
        l10n,
      ),
    );
  }

  Widget _body(
    BuildContext context,
    int selectedIndex,
    AppRoleDestination destination,
    AppLocalizations l10n,
  ) {
    if (kind == RoleHomeKind.tenantOwner && selectedIndex == 0) {
      final scheme = Theme.of(context).colorScheme;
      return ListView(
        children: [
          AppEmptyState(
            title: destination.label,
            description: l10n.sectionComingSoon,
          ),
          Card(
            elevation: 0,
            color: scheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(color: scheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(11),
                          child: Icon(
                            Icons.qr_code_scanner_rounded,
                            color: scheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.teacherRequestScanEntry,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.teacherRequestHomeDescription,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    label: l10n.teacherRequestScanEntry,
                    variant: AppButtonVariant.primaryGradient,
                    icon: Icons.qr_code_scanner_rounded,
                    isExpanded: true,
                    onPressed: () => context.push(AppRouter.kTeacherRequestScanner),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }
    return Center(
      child: AppEmptyState(
        title: destination.label,
        description: l10n.sectionComingSoon,
      ),
    );
  }

  List<AppRoleDestination> _destinations(AppLocalizations l10n) =>
      switch (kind) {
        RoleHomeKind.tenantOwner || RoleHomeKind.tenantStaff => [
          AppRoleDestination(
            label: l10n.home,
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
          ),
          AppRoleDestination(
            label: l10n.groups,
            icon: Icons.groups_outlined,
            selectedIcon: Icons.groups,
          ),
          AppRoleDestination(
            label: l10n.schedule,
            icon: Icons.calendar_month_outlined,
            selectedIcon: Icons.calendar_month,
          ),
          AppRoleDestination(label: l10n.more, icon: Icons.more_horiz),
        ],
        RoleHomeKind.tenantStudent => [
          AppRoleDestination(
            label: l10n.home,
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
          ),
          AppRoleDestination(
            label: l10n.studentSchedule,
            icon: Icons.calendar_month_outlined,
            selectedIcon: Icons.calendar_month,
          ),
          AppRoleDestination(
            label: l10n.studentCard,
            icon: Icons.badge_outlined,
            selectedIcon: Icons.badge,
          ),
          AppRoleDestination(
            label: l10n.profile,
            icon: Icons.person_outline,
            selectedIcon: Icons.person,
          ),
        ],
        RoleHomeKind.administrator => [
          AppRoleDestination(
            label: l10n.home,
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
          ),
          AppRoleDestination(
            label: l10n.teachers,
            icon: Icons.school_outlined,
            selectedIcon: Icons.school,
          ),
          AppRoleDestination(
            label: l10n.centers,
            icon: Icons.apartment_outlined,
            selectedIcon: Icons.apartment,
          ),
          AppRoleDestination(
            label: l10n.requests,
            icon: Icons.assignment_outlined,
            selectedIcon: Icons.assignment,
          ),
        ],
      };
}
