import 'dart:async';

import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_countdown_card.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class StudentSessionTile extends StatelessWidget {
  const StudentSessionTile({super.key, required this.session});
  final StudentTodaySession session;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        child: Row(
          children: [
            Icon(
              Icons.menu_book_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                session.groupName,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            Text(
              '${_time(context, session.startTime)} – ${_time(context, session.endTime)}',
              textDirection: TextDirection.ltr,
            ),
          ],
        ),
      ),
    );
  }
}

class StudentWeeklySlotTile extends StatelessWidget {
  const StudentWeeklySlotTile({super.key, required this.slot});
  final StudentWeeklySlot slot;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: AppCard(
      child: Row(
        children: [
          Icon(
            Icons.menu_book_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              slot.groupName,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          Text(
            MaterialLocalizations.of(context).formatTimeOfDay(
              TimeOfDay(
                hour: slot.startTime.hour,
                minute: slot.startTime.minute,
              ),
            ),
            textDirection: TextDirection.ltr,
          ),
        ],
      ),
    ),
  );
}

class StudentSessionCountdown extends StatefulWidget {
  const StudentSessionCountdown({super.key, required this.session});
  final StudentTodaySession session;

  @override
  State<StudentSessionCountdown> createState() =>
      _StudentSessionCountdownState();
}

class _StudentSessionCountdownState extends State<StudentSessionCountdown> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.session.endTime.difference(DateTime.now());
    if (remaining <= Duration.zero) {
      return StudentSessionTile(session: widget.session);
    }
    final duration = widget.session.endTime.difference(
      widget.session.startTime,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          child: Text(
            widget.session.groupName,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        AppCountdownCard(
          title: AppLocalizations.of(context)!.studentSessionRemaining,
          remaining: remaining,
          total: duration <= Duration.zero
              ? const Duration(seconds: 1)
              : duration,
          format: AppCountdownFormat.hoursMinutes,
        ),
      ],
    );
  }
}

String _time(BuildContext context, DateTime dateTime) =>
    MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));
