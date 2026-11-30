import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_state_widgets.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../../features/schedule/domain/schedule_models.dart';
import '../../../../features/schedule/presentation/schedule_cubit.dart';
import '../../../../features/schedule/presentation/schedule_state.dart';
import '../../../../l10n/app_localizations.dart';
import 'signature_dashboard_widgets.dart';

class StaffSessionSpotlight extends StatefulWidget {
  const StaffSessionSpotlight({required this.onOpenAttendance, super.key});

  final VoidCallback onOpenAttendance;

  @override
  State<StaffSessionSpotlight> createState() => _StaffSessionSpotlightState();
}

class _StaffSessionSpotlightState extends State<StaffSessionSpotlight> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ScheduleCubit>().loadDashboardSessions(quiet: true);
      }
    });
    _refreshTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (!mounted) return;
      setState(() {});
      context.read<ScheduleCubit>().loadDashboardSessions(quiet: true);
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return BlocBuilder<ScheduleCubit, ScheduleState>(
      builder: (context, state) {
        if (state.sessions.isEmpty &&
            (state.sessionsStatus == ScheduleLoadStatus.loading ||
                state.sessionsStatus == ScheduleLoadStatus.initial)) {
          return const AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ShimmerLoading.rectangular(height: 20),
                SizedBox(height: 12),
                ShimmerLoading.rectangular(height: 16, width: 190),
                SizedBox(height: 16),
                ShimmerLoading.rectangular(height: 42),
              ],
            ),
          );
        }
        if (state.sessions.isEmpty &&
            state.sessionsStatus == ScheduleLoadStatus.failure) {
          return AppErrorState(
            message: state.sessionsError ?? strings.authGenericError,
            retryLabel: strings.workspaceRetry,
            onRetry: () =>
                context.read<ScheduleCubit>().loadDashboardSessions(),
          );
        }

        final featured = _activeOrSoon(state.sessions, DateTime.now().toUtc());
        if (featured == null) {
          return _withRefreshError(
            context,
            state,
            DashboardSpotlight(
              title: strings.schedule,
              subtitle: strings.noLiveOrSoonSessions,
              actionLabel: strings.openAttendanceQr,
              onPressed: widget.onOpenAttendance,
              showStatusBadge: false,
            ),
          );
        }
        final locale = Localizations.localeOf(context);
        final subtitle = strings.sessionScheduleTime(
          AppFormatters.time(featured.startTime.toLocal(), locale: locale),
          AppFormatters.time(featured.endTime.toLocal(), locale: locale),
        );
        final live = !featured.startTime.isAfter(DateTime.now().toUtc());
        return _withRefreshError(
          context,
          state,
          DashboardSpotlight(
            title: featured.groupName,
            subtitle: subtitle,
            actionLabel: strings.openAttendanceQr,
            onPressed: widget.onOpenAttendance,
            live: live,
          ),
        );
      },
    );
  }

  Widget _withRefreshError(
    BuildContext context,
    ScheduleState state,
    Widget content,
  ) {
    final error = state.sessionsError;
    if (error == null) return content;
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
          child: Row(
            children: [
              Icon(Icons.error_outline_rounded, color: theme.colorScheme.error),
              const SizedBox(width: 8),
              Expanded(child: Text(error, style: theme.textTheme.bodySmall)),
              TextButton(
                onPressed: () =>
                    context.read<ScheduleCubit>().loadDashboardSessions(),
                child: Text(strings.workspaceRetry),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        content,
      ],
    );
  }

  ScheduleSession? _activeOrSoon(
    List<ScheduleSession> sessions,
    DateTime nowUtc,
  ) {
    final latestStart = nowUtc.add(const Duration(hours: 1));
    final candidates =
        sessions
            .where(
              (session) =>
                  !session.isCancelled &&
                  session.endTime.isAfter(nowUtc) &&
                  !session.startTime.isAfter(latestStart),
            )
            .toList(growable: false)
          ..sort((left, right) => left.startTime.compareTo(right.startTime));
    return candidates.isEmpty ? null : candidates.first;
  }
}
