import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_state_widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/role_discovery_cubit/role_discovery_cubit.dart';
import '../controllers/role_discovery_cubit/role_discovery_state.dart';
import '../widgets/auth_error_notice.dart';
import '../widgets/auth_feedback_notice.dart';
import '../widgets/auth_page_shell.dart';
import '../widgets/onboarding_logout_action.dart';

class RoleDiscoveryScreen extends StatelessWidget {
  const RoleDiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return BlocBuilder<RoleDiscoveryCubit, RoleDiscoveryState>(
      builder: (context, state) {
        if (state.status == RoleDiscoveryStatus.initial ||
            state.status == RoleDiscoveryStatus.loading) {
          return const OnboardingLogoutScaffold(body: AppLoadingState());
        }
        if (state.status == RoleDiscoveryStatus.failure &&
            state.assignedRoles == null) {
          return OnboardingLogoutScaffold(
            body: AppErrorState(
              title: strings.roleDiscoveryTitle,
              message: AuthErrorNotice.localizedMessage(
                strings,
                state.failure!,
              ),
              retryLabel: strings.profileLoadRetry,
              onRetry: context.read<RoleDiscoveryCubit>().load,
            ),
          );
        }
        final roles = state.assignedRoles?.roles ?? const <String>[];
        final supported = roles.where(_isSupportedRole).toList(growable: false);
        final isSaving = state.status == RoleDiscoveryStatus.selecting;

        return AuthPageShell(
          title: strings.roleDiscoveryTitle,
          subtitle: strings.roleDiscoverySubtitle,
          showLogoutAction: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.failure != null) ...[
                AuthFeedbackNotice(
                  title: strings.authGenericErrorTitle,
                  message: AuthErrorNotice.localizedMessage(
                    strings,
                    state.failure!,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              if (roles.isEmpty)
                AuthFeedbackNotice(
                  title: strings.roleDiscoveryTitle,
                  message: strings.roleDiscoveryNoRoles,
                )
              else if (supported.isEmpty)
                AuthFeedbackNotice(
                  title: strings.roleDiscoveryTitle,
                  message: strings.roleDiscoveryUnsupported,
                )
              else
                ...supported.map(
                  (role) => Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 12),
                    child: _RoleCard(
                      role: role,
                      title: _roleTitle(role, strings),
                      icon: _roleIcon(role),
                      selected: state.selectedRole == role,
                      onTap: isSaving
                          ? null
                          : () =>
                                context.read<RoleDiscoveryCubit>().select(role),
                    ),
                  ),
                ),
              if (supported.isNotEmpty) ...[
                const SizedBox(height: 8),
                AppButton(
                  label: strings.roleDiscoveryContinue,
                  variant: AppButtonVariant.primaryGradient,
                  isExpanded: true,
                  isLoading: isSaving,
                  onPressed: isSaving || state.selectedRole == null
                      ? null
                      : () => _continue(context),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _continue(BuildContext context) async {
    final success = await context.read<RoleDiscoveryCubit>().continueWithRole();
    if (success && context.mounted) AppRouter.routeUserByRole(context);
  }

  bool _isSupportedRole(String role) => switch (role.toLowerCase()) {
    'superadmin' ||
    'teacher' ||
    'assistant' ||
    'student' ||
    'administrator' => true,
    _ => false,
  };

  String _roleTitle(String role, AppLocalizations strings) =>
      switch (role.toLowerCase()) {
        'superadmin' || 'teacher' => strings.teacherWorkspace,
        'assistant' => strings.assistantWorkspace,
        'student' => strings.studentWorkspace,
        'administrator' => strings.administratorWorkspace,
        _ => role,
      };

  IconData _roleIcon(String role) => switch (role.toLowerCase()) {
    'superadmin' || 'teacher' => Icons.cast_for_education_rounded,
    'assistant' => Icons.support_agent_rounded,
    'student' => Icons.school_rounded,
    'administrator' => Icons.admin_panel_settings_outlined,
    _ => Icons.work_outline_rounded,
  };
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.role,
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String role;
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      onTap: onTap,
      color: selected ? scheme.primaryContainer.withValues(alpha: 0.45) : null,
      padding: const EdgeInsetsDirectional.all(14),
      child: Row(
        children: [
          Icon(icon, color: scheme.primary, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          Icon(
            selected
                ? Icons.radio_button_checked_rounded
                : Icons.radio_button_unchecked_rounded,
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
