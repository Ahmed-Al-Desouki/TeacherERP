import 'package:flutter/material.dart';

class AppAnimatedCounter extends StatelessWidget {
  const AppAnimatedCounter({
    super.key,
    required this.value,
    this.semanticLabel,
    this.formatter,
    this.style,
    this.duration = const Duration(milliseconds: 450),
    this.fractionDigits = 0,
  }) : assert(duration >= Duration.zero),
       assert(fractionDigits >= 0);

  final double value;
  final String? semanticLabel;
  final String Function(double value)? formatter;
  final TextStyle? style;
  final Duration duration;
  final int fractionDigits;

  String _format(double value) =>
      formatter?.call(value) ?? value.toStringAsFixed(fractionDigits);

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    return Semantics(
      label: semanticLabel,
      value: _format(value),
      child: ExcludeSemantics(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: value, end: value),
          duration: disabled ? Duration.zero : duration,
          curve: Curves.easeOutCubic,
          builder: (context, animatedValue, child) => Text(
            _format(animatedValue),
            style: style ?? Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}
