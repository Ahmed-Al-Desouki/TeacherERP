import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/workspace_models.dart';

class AttendanceCenterGeofenceSummary extends StatelessWidget {
  const AttendanceCenterGeofenceSummary({
    super.key,
    required this.centers,
    required this.errorMessage,
    required this.onRetry,
    required this.onManageCenters,
  });

  final List<CenterWorkspace> centers;
  final String? errorMessage;
  final VoidCallback onRetry;
  final VoidCallback? onManageCenters;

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
              Icon(Icons.radar_rounded, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  strings.attendanceGeofenceTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            strings.attendanceGeofenceDescription,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (errorMessage != null) ...[
            const SizedBox(height: 10),
            Text(errorMessage!, style: theme.textTheme.bodySmall),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(strings.workspaceRetry),
              ),
            ),
          ] else if (centers.isEmpty) ...[
            const SizedBox(height: 12),
            Text(
              strings.attendanceGeofenceNoCenters,
              style: theme.textTheme.bodyMedium,
            ),
          ] else ...[
            const SizedBox(height: 12),
            for (final center in centers) ...[
              _CenterRadiusRow(center: center),
              if (center != centers.last) const SizedBox(height: 8),
            ],
          ],
          if (onManageCenters != null) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onManageCenters,
              icon: const Icon(Icons.tune_rounded),
              label: Text(strings.attendanceGeofenceManage),
            ),
          ],
        ],
      ),
    );
  }
}

class _CenterRadiusRow extends StatelessWidget {
  const _CenterRadiusRow({required this.center});

  final CenterWorkspace center;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strings = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(Icons.apartment_rounded, color: theme.colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              center.name,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 10, 6),
              child: Text(
                strings.attendanceGeofenceRadius(center.geofenceRadiusMeters),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
