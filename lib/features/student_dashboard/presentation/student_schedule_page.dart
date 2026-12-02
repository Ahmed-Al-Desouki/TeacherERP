import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'student_dashboard_cubit.dart';
import 'student_no_membership_state.dart';
import 'student_timeline_cubit.dart';
import 'student_timeline_list.dart';

class StudentSchedulePage extends StatelessWidget {
  const StudentSchedulePage({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<StudentDashboardCubit, StudentDashboardState>(
        builder: (context, state) {
          final l10n = AppLocalizations.of(context)!;
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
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
          final sessions = data.todaySessions;
          final slots = data.todaySlots;
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.studentTodaySchedule,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  if (sessions.isEmpty && slots.isEmpty)
                    AppCard(child: Text(l10n.studentNoSessionsToday))
                  else if (sessions.isNotEmpty)
                    ...sessions.map(
                      (session) => _ActualSessionCard(session: session),
                    )
                  else
                    ...slots.map((slot) => _WeeklySlotCard(slot: slot)),
                  const SizedBox(height: 20),
                  Text(
                    l10n.studentWeekTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  if (data.weeklySlots.isEmpty)
                    AppCard(child: Text(l10n.studentNoSessionsToday))
                  else
                    ...data.weeklySlots.map(
                      (slot) => _WeeklySlotCard(slot: slot),
                    ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.studentTimelineTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  BlocProvider(
                    create: (_) => StudentTimelineCubit(getIt())..load(),
                    child: const StudentTimelineList(),
                  ),
                ],
              ),
            ),
          );
        },
      );
}

class _ActualSessionCard extends StatelessWidget {
  const _ActualSessionCard({required this.session});
  final StudentTodaySession session;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: AppCard(
      child: Row(
        children: [
          const Icon(Icons.menu_book_outlined),
          const SizedBox(width: 10),
          Expanded(child: Text(session.groupName)),
          Text(
            '${_time(context, session.startTime)} – ${_time(context, session.endTime)}',
            textDirection: ui.TextDirection.ltr,
          ),
        ],
      ),
    ),
  );
}

class _WeeklySlotCard extends StatelessWidget {
  const _WeeklySlotCard({required this.slot});
  final StudentWeeklySlot slot;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: AppCard(
      child: Row(
        children: [
          const Icon(Icons.menu_book_outlined),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat.E(
                    Localizations.localeOf(context).toLanguageTag(),
                  ).format(DateTime(2024, 1, 7 + slot.day)),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                Text(slot.groupName),
              ],
            ),
          ),
          Text(
            MaterialLocalizations.of(context).formatTimeOfDay(
              TimeOfDay(
                hour: slot.startTime.hour,
                minute: slot.startTime.minute,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

String _time(BuildContext context, DateTime dateTime) =>
    MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));
