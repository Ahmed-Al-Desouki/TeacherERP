import 'package:flutter/material.dart';

import '../theme/app_semantic_colors.dart';

enum StatusBadgeTone { primary, success, warning, error, info, neutral }

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.tone,
    this.icon,
  });

  final String label;
  final StatusBadgeTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final semantic = Theme.of(context).extension<AppSemanticColors>()!;
    final (foreground, background, defaultIcon) = switch (tone) {
      StatusBadgeTone.primary => (
        scheme.primary,
        scheme.primaryContainer,
        Icons.circle_outlined,
      ),
      StatusBadgeTone.success => (
        semantic.success,
        semantic.successContainer,
        Icons.check_circle_outline,
      ),
      StatusBadgeTone.warning => (
        semantic.warning,
        semantic.warningContainer,
        Icons.warning_amber_rounded,
      ),
      StatusBadgeTone.error => (
        scheme.error,
        scheme.errorContainer,
        Icons.error_outline,
      ),
      StatusBadgeTone.info => (
        semantic.info,
        semantic.infoContainer,
        Icons.info_outline,
      ),
      StatusBadgeTone.neutral => (
        scheme.onSurfaceVariant,
        scheme.surfaceContainerHigh,
        Icons.circle_outlined,
      ),
    };

    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 32),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 10,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon ?? defaultIcon, size: 16, color: foreground),
            const SizedBox(width: 6),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}
