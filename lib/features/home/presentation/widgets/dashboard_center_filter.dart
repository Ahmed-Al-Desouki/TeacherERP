import 'package:flutter/material.dart';

import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class DashboardCenterFilter extends StatelessWidget {
  const DashboardCenterFilter({
    super.key,
    required this.centers,
    required this.selectedCenterId,
    required this.loading,
    required this.errorMessage,
    required this.onSelected,
  });

  static const _allCentersValue = '__all_centers__';

  final List<CenterWorkspace> centers;
  final String? selectedCenterId;
  final bool loading;
  final String? errorMessage;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.apartment_rounded,
                  color: theme.colorScheme.primary,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.centerDashboardFilter,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedCenterId ?? _allCentersValue,
                        isExpanded: true,
                        borderRadius: BorderRadius.circular(14),
                        icon: const Icon(Icons.expand_more_rounded),
                        onChanged: loading
                            ? null
                            : (value) {
                                if (value == null) return;
                                onSelected(
                                  value == _allCentersValue ? null : value,
                                );
                              },
                        items: [
                          DropdownMenuItem<String>(
                            value: _allCentersValue,
                            child: Text(strings.allCenters),
                          ),
                          for (final center in centers)
                            DropdownMenuItem<String>(
                              value: center.id,
                              child: Text(
                                center.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (loading) ...[
                const SizedBox(width: 8),
                SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ],
          ),
          if (errorMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              errorMessage!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
