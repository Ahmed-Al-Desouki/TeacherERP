import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../groups_students/domain/groups_students_models.dart';
import 'schedule_group_picker_dialog.dart';
import 'schedule_state.dart';

enum ScheduleBulkMode { cancel, shift }

class ScheduleBulkInput {
  const ScheduleBulkInput({
    required this.from,
    required this.to,
    required this.groupIds,
    this.reason,
    this.shiftMinutes,
  });

  final DateTime from;
  final DateTime to;
  final List<String>? groupIds;
  final String? reason;
  final int? shiftMinutes;
}

Future<ScheduleBulkInput?> showScheduleBulkDialog({
  required BuildContext context,
  required ScheduleBulkMode mode,
  required ScheduleState state,
  required List<GroupProfile> groups,
}) => showDialog<ScheduleBulkInput>(
  context: context,
  builder: (_) => _ScheduleBulkDialog(mode: mode, state: state, groups: groups),
);

class _ScheduleBulkDialog extends StatefulWidget {
  const _ScheduleBulkDialog({
    required this.mode,
    required this.state,
    required this.groups,
  });

  final ScheduleBulkMode mode;
  final ScheduleState state;
  final List<GroupProfile> groups;

  @override
  State<_ScheduleBulkDialog> createState() => _ScheduleBulkDialogState();
}

class _ScheduleBulkDialogState extends State<_ScheduleBulkDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reason = TextEditingController();
  final _shift = TextEditingController();
  bool _showRangeError = false;
  bool _showGroupLimitError = false;
  late DateTimeRange _range;
  List<String> _selectedGroupIds = const [];

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    var start = DateUtils.dateOnly(widget.state.from);
    if (start.isBefore(today)) start = today;
    var end = DateUtils.dateOnly(widget.state.to);
    if (end.isBefore(start)) end = start;
    _range = DateTimeRange(start: start, end: end);
  }

  @override
  void dispose() {
    _reason.dispose();
    _shift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final title = widget.mode == ScheduleBulkMode.cancel
        ? strings.scheduleBulkCancel
        : strings.scheduleBulkShift;
    return AlertDialog(
      title: Text(title),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.scheduleBulkRange,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 4),
              OutlinedButton.icon(
                onPressed: _pickRange,
                icon: const Icon(Icons.date_range_rounded),
                label: Text(
                  '${MaterialLocalizations.of(context).formatMediumDate(_range.start)} – ${MaterialLocalizations.of(context).formatMediumDate(_range.end)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (_showRangeError)
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 4),
                  child: Text(
                    strings.scheduleDateRangeInvalid,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _pickGroups,
                icon: const Icon(Icons.groups_2_outlined),
                label: Text(_groupSummary(strings)),
              ),
              if (_showGroupLimitError)
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 4),
                  child: Text(
                    strings.scheduleGroupLimit,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              if (widget.mode == ScheduleBulkMode.cancel) ...[
                const SizedBox(height: 10),
                AppTextField(
                  controller: _reason,
                  label: strings.scheduleCancelReason,
                  hint: strings.scheduleCancelReasonHint,
                  maxLength: 300,
                  maxLines: 2,
                  validator: (value) => (value?.length ?? 0) > 300
                      ? strings.scheduleReasonLimit
                      : null,
                ),
              ] else ...[
                const SizedBox(height: 10),
                AppTextField(
                  controller: _shift,
                  label: strings.scheduleShiftMinutes,
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^-?\d*$')),
                  ],
                  validator: _validateShift,
                ),
              ],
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
          icon: const Icon(Icons.arrow_forward_rounded),
          label: Text(strings.confirm),
        ),
      ],
    );
  }

  bool get _rangeIsValid {
    final from = DateUtils.dateOnly(_range.start);
    final to = DateTime(
      _range.end.year,
      _range.end.month,
      _range.end.day,
      23,
      59,
      59,
      999,
    );
    final span = to.toUtc().difference(from.toUtc());
    return !to.isBefore(from) && span <= const Duration(days: 62);
  }

  String? _validateShift(String? value) {
    final strings = AppLocalizations.of(context)!;
    final shift = int.tryParse(value?.trim() ?? '');
    return shift == null || shift == 0 || shift < -720 || shift > 720
        ? strings.scheduleShiftInvalid
        : null;
  }

  String _groupSummary(AppLocalizations strings) => _selectedGroupIds.isEmpty
      ? strings.scheduleAllGroups
      : strings.scheduleSelectedGroupCount(_selectedGroupIds.length);

  Future<void> _pickRange() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final start = _range.start.isBefore(today) ? today : _range.start;
    final end = _range.end.isBefore(start) ? start : _range.end;
    final selected = await showDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 1095)),
      initialDateRange: DateTimeRange(start: start, end: end),
      helpText: AppLocalizations.of(context)!.scheduleBulkRange,
    );
    if (selected != null && mounted) {
      setState(() {
        _range = selected;
        _showRangeError = false;
      });
    }
  }

  Future<void> _pickGroups() async {
    final selected = await showScheduleGroupPickerDialog(
      context: context,
      groups: widget.groups,
      selectedGroupIds: _selectedGroupIds,
    );
    if (selected != null && mounted) {
      setState(() {
        _selectedGroupIds = selected;
        _showGroupLimitError = selected.length > 100;
      });
    }
  }

  void _submit() {
    if (_selectedGroupIds.length > 100) {
      setState(() => _showGroupLimitError = true);
      return;
    }
    if (!_rangeIsValid) {
      setState(() => _showRangeError = true);
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    final to = DateTime(
      _range.end.year,
      _range.end.month,
      _range.end.day,
      23,
      59,
      59,
      999,
    );
    Navigator.of(context).pop(
      ScheduleBulkInput(
        from: DateUtils.dateOnly(_range.start),
        to: to,
        groupIds: _selectedGroupIds.isEmpty
            ? null
            : List.unmodifiable(_selectedGroupIds),
        reason: _reason.text.trim().isEmpty ? null : _reason.text.trim(),
        shiftMinutes: widget.mode == ScheduleBulkMode.shift
            ? int.parse(_shift.text.trim())
            : null,
      ),
    );
  }
}
