import 'package:flutter/material.dart';

import 'app_card.dart';
import 'motion/app_animated_counter.dart';

class AnimatedMetricText extends StatelessWidget {
  const AnimatedMetricText({
    super.key,
    required this.value,
    this.semanticLabel,
    this.formatter,
    this.style,
    this.fractionDigits = 0,
  });

  final double value;
  final String? semanticLabel;
  final String Function(double value)? formatter;
  final TextStyle? style;
  final int fractionDigits;

  @override
  Widget build(BuildContext context) => AppAnimatedCounter(
    value: value,
    semanticLabel: semanticLabel,
    formatter: formatter,
    style: style,
    fractionDigits: fractionDigits,
  );
}

class AppKpiTile extends StatelessWidget {
  const AppKpiTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.caption,
    this.semanticLabel,
    this.formatter,
    this.accent,
  });

  final String label;
  final double value;
  final IconData icon;
  final String? caption;
  final String? semanticLabel;
  final String Function(double value)? formatter;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = accent ?? theme.colorScheme.primary;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Icon(icon, color: color, size: 20),
              ),
            ),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) => SizedBox(
              width: constraints.maxWidth,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: AnimatedMetricText(
                  value: value,
                  semanticLabel: semanticLabel ?? label,
                  formatter: formatter,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall,
          ),
          if (caption != null) ...[
            const SizedBox(height: 4),
            Text(
              caption!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
