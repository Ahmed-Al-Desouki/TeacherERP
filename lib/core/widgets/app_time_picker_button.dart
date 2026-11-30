import 'package:flutter/material.dart';

/// Consistent single-line time selection for forms and schedule editors.
class AppTimePickerButton extends StatelessWidget {
  const AppTimePickerButton({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final TimeOfDay value;
  final ValueChanged<TimeOfDay> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final timeLabel = MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(value, alwaysUse24HourFormat: true);
    return OutlinedButton.icon(
      onPressed: enabled ? () => _pick(context) : null,
      icon: const Icon(Icons.schedule_rounded),
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(timeLabel, maxLines: 1, softWrap: false),
      ),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final selected = await showTimePicker(context: context, initialTime: value);
    if (selected != null && context.mounted) onChanged(selected);
  }
}
