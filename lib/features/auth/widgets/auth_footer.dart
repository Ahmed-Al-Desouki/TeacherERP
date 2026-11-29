import 'package:flutter/material.dart';

import '../../../core/theme/app_semantic_colors.dart';
import '../../../l10n/app_localizations.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strings = AppLocalizations.of(context)!;
    final semantic = theme.extension<AppSemanticColors>()!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 18,
        runSpacing: 10,
        children: [
          _AuthTrustPoint(
            icon: Icons.privacy_tip_outlined,
            label: strings.authFooterPrivacy,
            color: semantic.success,
          ),
          _AuthTrustPoint(
            icon: Icons.lock_outline_rounded,
            label: strings.authFooterSecure,
            color: theme.colorScheme.primary,
          ),
          _AuthTrustPoint(
            icon: Icons.school_outlined,
            label: strings.authFooterLearning,
            color: semantic.info,
          ),
        ],
      ),
    );
  }
}

class _AuthTrustPoint extends StatelessWidget {
  const _AuthTrustPoint({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 19, color: color),
      const SizedBox(width: 7),
      Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}
