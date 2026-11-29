import 'package:flutter/material.dart';

import '../theme/app_semantic_colors.dart';
import 'app_card.dart';

class AppSecurityRuleCard extends StatelessWidget {
  const AppSecurityRuleCard({
    super.key,
    required this.title,
    required this.radiusMeters,
    required this.radiusLabel,
    required this.rejectOutsideLabel,
    required this.warningOnlyLabel,
    required this.rejectOutside,
    required this.warningOnly,
    required this.onRejectOutsideChanged,
    required this.onWarningOnlyChanged,
    this.mapPreview,
  });

  final String title;
  final int radiusMeters;
  final String radiusLabel;
  final String rejectOutsideLabel;
  final String warningOnlyLabel;
  final bool rejectOutside;
  final bool warningOnly;
  final ValueChanged<bool> onRejectOutsideChanged;
  final ValueChanged<bool> onWarningOnlyChanged;
  final Widget? mapPreview;

  @override
  Widget build(BuildContext context) {
    final semantic = Theme.of(context).extension<AppSemanticColors>()!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 150,
              child: mapPreview ?? _RadiusPreview(radiusMeters: radiusMeters),
            ),
          ),
          const SizedBox(height: 8),
          Text(radiusLabel, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          _RuleSwitchRow(
            icon: Icons.location_off_outlined,
            iconColor: Theme.of(context).colorScheme.error,
            label: rejectOutsideLabel,
            value: rejectOutside,
            onChanged: onRejectOutsideChanged,
          ),
          _RuleSwitchRow(
            icon: Icons.notifications_active_outlined,
            iconColor: semantic.warning,
            label: warningOnlyLabel,
            value: warningOnly,
            onChanged: onWarningOnlyChanged,
          ),
        ],
      ),
    );
  }
}

class _RuleSwitchRow extends StatelessWidget {
  const _RuleSwitchRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    toggled: value,
    child: Row(
      children: [
        Icon(icon, color: iconColor),
        const SizedBox(width: 10),
        Expanded(child: Text(label)),
        Switch(value: value, onChanged: onChanged),
      ],
    ),
  );
}

class _RadiusPreview extends StatelessWidget {
  const _RadiusPreview({required this.radiusMeters});

  final int radiusMeters;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surfaceContainerLow,
    child: CustomPaint(
      painter: _RadiusPainter(
        ring: Theme.of(context).colorScheme.primary.withValues(alpha: 0.18),
        outline: Theme.of(context).colorScheme.primary,
        pin: Theme.of(context).colorScheme.error,
      ),
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            child: Text('$radiusMeters m'),
          ),
        ),
      ),
    ),
  );
}

class _RadiusPainter extends CustomPainter {
  const _RadiusPainter({
    required this.ring,
    required this.outline,
    required this.pin,
  });

  final Color ring;
  final Color outline;
  final Color pin;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.height * 0.35;
    canvas.drawCircle(center, radius, Paint()..color = ring);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = outline
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    canvas.drawCircle(center, 6, Paint()..color = pin);
  }

  @override
  bool shouldRepaint(covariant _RadiusPainter oldDelegate) =>
      ring != oldDelegate.ring ||
      outline != oldDelegate.outline ||
      pin != oldDelegate.pin;
}
