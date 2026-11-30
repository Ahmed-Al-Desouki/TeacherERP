import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/app_time_picker_button.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';

class GroupSlotDraft {
  GroupSlotDraft({
    required this.day,
    required this.startMinutes,
    required this.durationMinutes,
  }) : duration = TextEditingController(text: durationMinutes.toString());

  factory GroupSlotDraft.fromSlot(GroupSlot slot) => GroupSlotDraft(
    day: slot.day,
    startMinutes: slot.startMinutes,
    durationMinutes: slot.durationMinutes,
  );

  Weekday day;
  int startMinutes;
  int durationMinutes;
  final TextEditingController duration;

  GroupSlot toModel() => GroupSlot(
    day: day,
    startMinutes: startMinutes,
    durationMinutes: int.tryParse(duration.text) ?? durationMinutes,
  );

  void dispose() => duration.dispose();
}

class GroupScheduleFields extends StatelessWidget {
  const GroupScheduleFields({
    super.key,
    required this.slots,
    required this.scheduleOnly,
    required this.effectiveFrom,
    required this.onPickDate,
    required this.onChanged,
    required this.onAdd,
    required this.onRemove,
  });

  final List<GroupSlotDraft> slots;
  final bool scheduleOnly;
  final DateTime? effectiveFrom;
  final VoidCallback onPickDate;
  final VoidCallback onChanged;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            strings.groupSchedule,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (scheduleOnly) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onPickDate,
              icon: const Icon(Icons.event_available_outlined),
              label: Text(
                effectiveFrom == null
                    ? strings.groupEffectiveFromDefault
                    : '${strings.groupEffectiveFrom}: ${_dateLabel(effectiveFrom!)}',
              ),
            ),
          ],
          const SizedBox(height: 8),
          for (var index = 0; index < slots.length; index++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _GroupSlotEditor(
                key: ObjectKey(slots[index]),
                slot: slots[index],
                onChanged: onChanged,
                onRemove: slots.length <= 1 ? null : () => onRemove(index),
              ),
            ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: slots.length >= 14 ? null : onAdd,
              icon: const Icon(Icons.add_rounded),
              label: Text(strings.groupSlotAdd),
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupSlotEditor extends StatelessWidget {
  const _GroupSlotEditor({
    super.key,
    required this.slot,
    required this.onChanged,
    required this.onRemove,
  });

  final GroupSlotDraft slot;
  final VoidCallback onChanged;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth < 420
          ? Column(
              children: [
                Row(
                  children: [
                    Expanded(child: _dayField(strings)),
                    if (onRemove != null) _removeButton(strings),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: _timeField()),
                    const SizedBox(width: 8),
                    Expanded(child: _durationField(strings)),
                  ],
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _dayField(strings)),
                const SizedBox(width: 8),
                Expanded(flex: 3, child: _timeField()),
                const SizedBox(width: 8),
                Expanded(flex: 2, child: _durationField(strings)),
                if (onRemove != null) _removeButton(strings),
              ],
            ),
    );
  }

  Widget _dayField(AppLocalizations strings) =>
      DropdownButtonFormField<Weekday>(
        initialValue: slot.day,
        decoration: InputDecoration(labelText: strings.dayLabel),
        items: [
          for (final day in Weekday.values)
            DropdownMenuItem(
              value: day,
              child: Text(_weekdayLabel(strings, day)),
            ),
        ],
        onChanged: (value) {
          if (value != null) slot.day = value;
          onChanged();
        },
      );

  Widget _timeField() => AppTimePickerButton(
    value: TimeOfDay(
      hour: slot.startMinutes ~/ 60,
      minute: slot.startMinutes % 60,
    ),
    onChanged: (time) {
      slot.startMinutes = time.hour * 60 + time.minute;
      onChanged();
    },
  );

  Widget _durationField(AppLocalizations strings) => AppTextField(
    controller: slot.duration,
    label: strings.groupSlotDuration,
    keyboardType: TextInputType.number,
    onChanged: (value) {
      slot.durationMinutes = int.tryParse(value) ?? 0;
      onChanged();
    },
  );

  Widget _removeButton(AppLocalizations strings) => IconButton(
    tooltip: strings.groupSlotRemove,
    onPressed: onRemove,
    icon: const Icon(Icons.close_rounded),
  );
}

String _weekdayLabel(AppLocalizations strings, Weekday day) => switch (day) {
  Weekday.sunday => strings.daySunday,
  Weekday.monday => strings.dayMonday,
  Weekday.tuesday => strings.dayTuesday,
  Weekday.wednesday => strings.dayWednesday,
  Weekday.thursday => strings.dayThursday,
  Weekday.friday => strings.dayFriday,
  Weekday.saturday => strings.daySaturday,
};

String _dateLabel(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
