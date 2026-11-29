import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_state_widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/device_session.dart';
import '../controllers/device_sessions_cubit/device_sessions_cubit.dart';
import '../widgets/auth_error_notice.dart';
import '../widgets/auth_feedback_notice.dart';

class DeviceSessionsScreen extends StatelessWidget {
  const DeviceSessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        title: Text(strings.sessionsTitle),
        leading: const BackButton(),
        actions: [
          IconButton(
            tooltip: strings.sessionsRefresh,
            onPressed: () => context.read<DeviceSessionsCubit>().loadSessions(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: BlocBuilder<DeviceSessionsCubit, DeviceSessionsState>(
        builder: (context, state) {
          final cubit = context.read<DeviceSessionsCubit>();
          if (state is DeviceSessionsInitial ||
              (state is DeviceSessionsLoading &&
                  state.previousSessions.isEmpty &&
                  state.action == DeviceSessionAction.load)) {
            return const AppLoadingState();
          }
          if (state is DeviceSessionsFailed && state.previousSessions.isEmpty) {
            return AppErrorState(
              title: strings.sessionsTitle,
              message: AuthErrorNotice.localizedMessage(strings, state.failure),
              retryLabel: strings.sessionsRefresh,
              onRetry: cubit.loadSessions,
            );
          }

          final sessions = cubit.sessions;
          final busy = cubit.isBusy;
          return RefreshIndicator(
            onRefresh: cubit.loadSessions,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              children: [
                if (state is DeviceSessionsFailed) ...[
                  _FailureNotice(
                    message: AuthErrorNotice.localizedMessage(
                      strings,
                      state.failure,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                AppButton(
                  label: strings.sessionsLogoutAll,
                  icon: Icons.logout,
                  variant: AppButtonVariant.destructive,
                  isExpanded: true,
                  isLoading:
                      busy &&
                      state is DeviceSessionsLoading &&
                      state.action == DeviceSessionAction.logoutAll,
                  onPressed: busy
                      ? null
                      : () => _confirmLogoutAll(context, strings),
                ),
                const SizedBox(height: 16),
                if (sessions.isEmpty)
                  AppCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: AppEmptyState(
                        title: strings.sessionsEmpty,
                        icon: Icons.devices_outlined,
                      ),
                    ),
                  )
                else
                  for (final session in sessions) ...[
                    _DeviceSessionCard(
                      session: session,
                      locale: Localizations.localeOf(context),
                      isBusy: busy,
                      isRevoking:
                          busy &&
                          state is DeviceSessionsLoading &&
                          ((state.action == DeviceSessionAction.revoke &&
                                  state.targetSessionId == session.id) ||
                              (session.isCurrent &&
                                  state.action == DeviceSessionAction.logout)),
                      onRevoke: () => _confirmRevoke(context, strings, session),
                      onLogout: () => _confirmLogoutCurrent(context, strings),
                    ),
                    const SizedBox(height: 12),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmLogoutCurrent(
    BuildContext context,
    AppLocalizations strings,
  ) async {
    final confirmed = await _confirm(
      context,
      strings.sessionsLogoutCurrentTitle,
      strings.sessionsLogoutCurrentBody,
      strings,
    );
    if (confirmed && context.mounted) {
      await context.read<DeviceSessionsCubit>().logoutCurrentDevice();
    }
  }

  Future<void> _confirmLogoutAll(
    BuildContext context,
    AppLocalizations strings,
  ) async {
    final confirmed = await _confirm(
      context,
      strings.sessionsLogoutAllTitle,
      strings.sessionsLogoutAllBody,
      strings,
    );
    if (confirmed && context.mounted) {
      await context.read<DeviceSessionsCubit>().logoutAllDevices();
    }
  }

  Future<void> _confirmRevoke(
    BuildContext context,
    AppLocalizations strings,
    DeviceSession session,
  ) async {
    final confirmed = await _confirm(
      context,
      strings.sessionsRevokeTitle,
      strings.sessionsRevokeBody,
      strings,
    );
    if (confirmed && context.mounted) {
      await context.read<DeviceSessionsCubit>().revokeSession(session);
    }
  }

  Future<bool> _confirm(
    BuildContext context,
    String title,
    String body,
    AppLocalizations strings,
  ) async =>
      await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(strings.sessionsCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(strings.sessionsConfirm),
            ),
          ],
        ),
      ) ??
      false;
}

class _DeviceSessionCard extends StatelessWidget {
  const _DeviceSessionCard({
    required this.session,
    required this.locale,
    required this.isBusy,
    required this.isRevoking,
    required this.onRevoke,
    required this.onLogout,
  });

  final DeviceSession session;
  final Locale locale;
  final bool isBusy;
  final bool isRevoking;
  final VoidCallback onRevoke;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final title = session.isCurrent
        ? strings.sessionsCurrentDevice
        : strings.sessionsOtherDevice;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                session.isCurrent ? Icons.phone_iphone : Icons.devices,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      session.deviceName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (!session.isCurrent) ...[
                      const SizedBox(height: 4),
                      Text(title),
                    ],
                  ],
                ),
              ),
              if (session.isCurrent)
                Chip(
                  label: Text(strings.sessionsCurrentDevice),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 14),
          _SessionDateLine(
            label: strings.sessionsCreatedAt,
            value: session.createdAt,
            locale: locale,
          ),
          const SizedBox(height: 6),
          _SessionDateLine(
            label: strings.sessionsLastActive,
            value: session.lastActiveAt,
            locale: locale,
          ),
          const SizedBox(height: 12),
          AppButton(
            label: session.isCurrent
                ? strings.sessionsLogoutCurrent
                : strings.sessionsRevoke,
            icon: Icons.logout,
            variant: AppButtonVariant.destructive,
            isExpanded: true,
            isLoading: isRevoking,
            onPressed: isBusy
                ? null
                : (session.isCurrent ? onLogout : onRevoke),
          ),
        ],
      ),
    );
  }
}

class _SessionDateLine extends StatelessWidget {
  const _SessionDateLine({
    required this.label,
    required this.value,
    required this.locale,
  });

  final String label;
  final DateTime value;
  final Locale locale;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(label)),
      Text(AppFormatters.dateTime(value.toLocal(), locale: locale)),
    ],
  );
}

class _FailureNotice extends StatelessWidget {
  const _FailureNotice({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => AuthFeedbackNotice(
    title: AppLocalizations.of(context)!.authGenericErrorTitle,
    message: message,
  );
}
