import 'package:flutter/material.dart';

import 'app_card.dart';

enum AppCountdownFormat { hoursMinutes, minutesSeconds }

class AppCountdownCard extends StatelessWidget {
  const AppCountdownCard({
    super.key,
    required this.title,
    required this.remaining,
    required this.total,
    this.format = AppCountdownFormat.minutesSeconds,
  }) : assert(total > Duration.zero);

  final String title;
  final Duration remaining;
  final Duration total;
  final AppCountdownFormat format;

  @override
  Widget build(BuildContext context) {
    final clamped = remaining.isNegative ? Duration.zero : remaining;
    final theme = Theme.of(context);
    final parts = _parts(clamped);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _TimeBox(value: parts.$1),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(':', style: theme.textTheme.headlineMedium),
              ),
              _TimeBox(value: parts.$2),
            ],
          ),
          const SizedBox(height: 12),
          Semantics(
            label: title,
            value: '${parts.$1}:${parts.$2}',
            child: LinearProgressIndicator(
              value: (clamped.inMilliseconds / total.inMilliseconds).clamp(
                0.0,
                1.0,
              ),
              minHeight: 6,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }

  (String, String) _parts(Duration value) {
    final first = format == AppCountdownFormat.hoursMinutes
        ? value.inHours
        : value.inMinutes;
    final second = format == AppCountdownFormat.hoursMinutes
        ? value.inMinutes.remainder(60)
        : value.inSeconds.remainder(60);
    return (
      first.toString().padLeft(2, '0'),
      second.toString().padLeft(2, '0'),
    );
  }
}

class _TimeBox extends StatelessWidget {
  const _TimeBox({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      child: Text(
        value,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
