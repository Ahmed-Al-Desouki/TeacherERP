import 'package:flutter/material.dart';

import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../groups_students/domain/groups_students_models.dart';

Future<List<String>?> showScheduleGroupPickerDialog({
  required BuildContext context,
  required List<GroupProfile> groups,
  required List<String> selectedGroupIds,
}) => showDialog<List<String>>(
  context: context,
  builder: (_) => _ScheduleGroupPickerDialog(
    groups: groups,
    selectedGroupIds: selectedGroupIds,
  ),
);

class _ScheduleGroupPickerDialog extends StatefulWidget {
  const _ScheduleGroupPickerDialog({
    required this.groups,
    required this.selectedGroupIds,
  });

  final List<GroupProfile> groups;
  final List<String> selectedGroupIds;

  @override
  State<_ScheduleGroupPickerDialog> createState() =>
      _ScheduleGroupPickerDialogState();
}

class _ScheduleGroupPickerDialogState
    extends State<_ScheduleGroupPickerDialog> {
  late bool _allGroups;
  late final Set<String> _selected;

  @override
  void initState() {
    super.initState();
    _allGroups = widget.selectedGroupIds.isEmpty;
    _selected = widget.selectedGroupIds.toSet();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.scheduleBulkGroups),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(strings.scheduleAllGroups),
              value: _allGroups,
              onChanged: (value) => setState(() => _allGroups = value),
            ),
            const Divider(),
            SizedBox(
              height: 300,
              child: widget.groups.isEmpty
                  ? AppEmptyState(title: strings.scheduleNoGroups)
                  : ListView.builder(
                      itemCount: widget.groups.length,
                      itemBuilder: (context, index) {
                        final group = widget.groups[index];
                        return CheckboxListTile(
                          value: !_allGroups && _selected.contains(group.id),
                          title: Text(group.name),
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          onChanged: _allGroups
                              ? null
                              : (value) => setState(() {
                                  if (value == true) {
                                    _selected.add(group.id);
                                  } else {
                                    _selected.remove(group.id);
                                  }
                                }),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(
            context,
          ).pop(_allGroups ? <String>[] : List<String>.unmodifiable(_selected)),
          child: Text(strings.confirm),
        ),
      ],
    );
  }
}
