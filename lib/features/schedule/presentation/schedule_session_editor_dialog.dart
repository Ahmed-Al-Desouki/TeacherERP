import 'package:flutter/material.dart';

import '../../../core/widgets/app_time_picker_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../groups_students/domain/groups_students_models.dart';
import '../domain/schedule_models.dart';

enum ScheduleSessionEditorMode { add, reschedule, move }

class ScheduleSessionEditInput {
  const ScheduleSessionEditInput({
    this.groupId,
    required this.startTime,
    this.durationMinutes,
  });

  final String? groupId;
  final DateTime startTime;
  final int? durationMinutes;
}

Future<ScheduleSessionEditInput?> showScheduleSessionEditorDialog({
  required BuildContext context,
  required ScheduleSessionEditorMode mode,
  required List<GroupProfile> groups,
  ScheduleSession? session,
}) => showDialog<ScheduleSessionEditInput>(
  context: context,
  builder: (_) => _ScheduleSessionEditorDialog(
    mode: mode,
    groups: groups,
    session: session,
  ),
);

class _ScheduleSessionEditorDialog extends StatefulWidget {
  const _ScheduleSessionEditorDialog({
    required this.mode,
    required this.groups,
    this.session,
  });

  final ScheduleSessionEditorMode mode;
  final List<GroupProfile> groups;
  final ScheduleSession? session;

  @override
  State<_ScheduleSessionEditorDialog> createState() =>
      _ScheduleSessionEditorDialogState();
}

class _ScheduleSessionEditorDialogState
    extends State<_ScheduleSessionEditorDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _duration;
  late DateTime _date;
  late TimeOfDay _time;
  String? _groupId;

  @override
  void initState() {
    super.initState();
    final initial =
        widget.session?.startTime.toLocal() ??
        DateTime.now().add(const Duration(hours: 1));
    _date = DateTime(initial.year, initial.month, initial.day);
    _time = TimeOfDay.fromDateTime(initial);
    _duration = TextEditingController(
      text: widget.session == null
          ? '60'
          : widget.session!.endTime
                .difference(widget.session!.startTime)
                .inMinutes
                .toString(),
    );
    if (widget.mode == ScheduleSessionEditorMode.add) {
      _groupId = widget.groups.firstOrNull?.id;
    } else if (widget.mode == ScheduleSessionEditorMode.move) {
      _groupId = widget.groups
          .where((group) => group.id != widget.session?.groupId)
          .firstOrNull
          ?.id;
    }
  }

  @override
  void dispose() {
    _duration.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final title = switch (widget.mode) {
      ScheduleSessionEditorMode.add => strings.scheduleExtraTitle,
      ScheduleSessionEditorMode.reschedule => strings.scheduleRescheduleTitle,
      ScheduleSessionEditorMode.move => strings.scheduleMoveTitle,
    };
    final buttonLabel = strings.workspaceSave;
    final firstDate = DateUtils.dateOnly(DateTime.now());
    return AlertDialog(
      title: Text(title),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.mode != ScheduleSessionEditorMode.reschedule) ...[
                DropdownButtonFormField<String>(
                  initialValue: _groupId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: strings.scheduleFilterGroups,
                  ),
                  items: [
                    for (final group in _selectableGroups)
                      DropdownMenuItem(
                        value: group.id,
                        child: Text(group.name),
                      ),
                  ],
                  onChanged: (value) => setState(() => _groupId = value),
                  validator: (value) => value == null || value.isEmpty
                      ? strings.scheduleNoGroups
                      : null,
                ),
                const SizedBox(height: 12),
              ],
              Text(
                strings.scheduleSessionDate,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 4),
              OutlinedButton.icon(
                onPressed: () => _pickDate(firstDate),
                icon: const Icon(Icons.calendar_month_outlined),
                label: Text(
                  MaterialLocalizations.of(context).formatMediumDate(_date),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: AppTimePickerButton(
                      value: _time,
                      onChanged: (value) => setState(() => _time = value),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: AppTextField(
                      controller: _duration,
                      label: widget.mode == ScheduleSessionEditorMode.add
                          ? strings.scheduleDurationMinutes
                          : strings.scheduleOptionalDuration,
                      keyboardType: TextInputType.number,
                      maxLength: 3,
                      validator: _validateDuration,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.save_outlined),
          label: Text(buttonLabel),
        ),
      ],
    );
  }

  List<GroupProfile> get _selectableGroups =>
      widget.mode == ScheduleSessionEditorMode.move
      ? widget.groups
            .where((group) => group.id != widget.session?.groupId)
            .toList(growable: false)
      : widget.groups;

  String? _validateDuration(String? value) {
    final strings = AppLocalizations.of(context)!;
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return widget.mode == ScheduleSessionEditorMode.add
          ? strings.scheduleDurationRequired
          : null;
    }
    final minutes = int.tryParse(text);
    if (minutes == null || minutes < 15 || minutes > 480) {
      return strings.scheduleDurationRange;
    }
    return null;
  }

  Future<void> _pickDate(DateTime firstDate) async {
    final initialDate = _date.isBefore(firstDate) ? firstDate : _date;
    final selected = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: firstDate.add(const Duration(days: 1095)),
    );
    if (selected != null && mounted) {
      setState(() => _date = DateUtils.dateOnly(selected));
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final durationText = _duration.text.trim();
    Navigator.of(context).pop(
      ScheduleSessionEditInput(
        groupId: _groupId,
        startTime: DateTime(
          _date.year,
          _date.month,
          _date.day,
          _time.hour,
          _time.minute,
        ),
        durationMinutes: durationText.isEmpty ? null : int.parse(durationText),
      ),
    );
  }
}
