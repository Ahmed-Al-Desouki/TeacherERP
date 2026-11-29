import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/workspace_models.dart';

class AssistantCenterAssignmentSheet extends StatefulWidget {
  const AssistantCenterAssignmentSheet({
    super.key,
    required this.member,
    required this.centers,
    required this.onSave,
  });

  final AssistantTeamMember member;
  final List<CenterWorkspace> centers;
  final Future<String?> Function(List<String> centerIds) onSave;

  @override
  State<AssistantCenterAssignmentSheet> createState() =>
      _AssistantCenterAssignmentSheetState();
}

class _AssistantCenterAssignmentSheetState
    extends State<AssistantCenterAssignmentSheet> {
  late final Set<String> _selectedCenterIds;
  bool _saving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    final availableIds = widget.centers.map((center) => center.id).toSet();
    _selectedCenterIds = widget.member.centerIds
        .where(availableIds.contains)
        .toSet();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 16),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * .72,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.assistantCentersTitle,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                strings.assistantCentersDescription,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(10, 5, 10, 5),
                    child: Text(
                      strings.assistantSelectedCentersCount(
                        _selectedCenterIds.length,
                      ),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: widget.centers.isEmpty
                    ? _emptyState(strings.assistantCentersEmpty, theme)
                    : ListView.separated(
                        padding: const EdgeInsetsDirectional.only(bottom: 8),
                        itemCount: widget.centers.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final center = widget.centers[index];
                          final selected = _selectedCenterIds.contains(
                            center.id,
                          );
                          return AppCard(
                            padding: EdgeInsets.zero,
                            child: CheckboxListTile(
                              value: selected,
                              onChanged: _saving
                                  ? null
                                  : (checked) =>
                                        _toggle(center.id, checked ?? false),
                              controlAffinity: ListTileControlAffinity.leading,
                              secondary: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? theme.colorScheme.primaryContainer
                                      : theme.colorScheme.secondaryContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.apartment_rounded,
                                  color: selected
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.secondary,
                                ),
                              ),
                              title: Text(
                                center.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall,
                              ),
                              subtitle: center.address == null
                                  ? null
                                  : Text(
                                      center.address!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                            ),
                          );
                        },
                      ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 4),
                Text(
                  _errorMessage!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _saving
                          ? null
                          : () => Navigator.of(context).pop(false),
                      child: Text(strings.teamCancel),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _saving ? null : _save,
                      icon: _saving
                          ? const SizedBox.square(
                              dimension: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check_rounded),
                      label: Text(strings.assistantCentersSave),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emptyState(String message, ThemeData theme) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.location_city_outlined,
          size: 36,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );

  void _toggle(String centerId, bool selected) {
    setState(() {
      if (selected) {
        _selectedCenterIds.add(centerId);
      } else {
        _selectedCenterIds.remove(centerId);
      }
      _errorMessage = null;
    });
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _errorMessage = null;
    });
    final centerIds = _selectedCenterIds.toList()..sort();
    final error = await widget.onSave(centerIds);
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _saving = false;
      _errorMessage = error;
    });
  }
}
