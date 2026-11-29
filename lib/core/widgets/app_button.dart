import 'package:flutter/material.dart';

import '../theme/app_gradients.dart';
import '../theme/app_semantic_colors.dart';

enum AppButtonVariant {
  primary,
  primaryGradient,
  secondary,
  text,
  success,
  destructive,
}

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.isSuccess = false,
    this.successLabel,
    this.gradient,
    this.isExpanded = false,
  }) : assert(!isSuccess || successLabel != null);

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool isSuccess;
  final String? successLabel;
  final Gradient? gradient;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final enabled = onPressed != null && !isLoading && !isSuccess;
    final child = _content(context, scheme);
    final VoidCallback? action = enabled ? onPressed : null;

    final Widget button = switch (variant) {
      AppButtonVariant.primary => FilledButton(onPressed: action, child: child),
      AppButtonVariant.primaryGradient => DecoratedBox(
        decoration: BoxDecoration(
          gradient: gradient ?? AppGradients.royalHero,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: action,
            borderRadius: BorderRadius.circular(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Center(child: child),
            ),
          ),
        ),
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: action,
        child: child,
      ),
      AppButtonVariant.text => TextButton(onPressed: action, child: child),
      AppButtonVariant.success => FilledButton(
        onPressed: action,
        style: FilledButton.styleFrom(
          backgroundColor: Theme.of(
            context,
          ).extension<AppSemanticColors>()!.success,
          foregroundColor: Theme.of(
            context,
          ).extension<AppSemanticColors>()!.onSuccess,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: child,
      ),
      AppButtonVariant.destructive => FilledButton(
        onPressed: action,
        style: FilledButton.styleFrom(
          backgroundColor: scheme.error,
          foregroundColor: scheme.onError,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: child,
      ),
    };

    return isExpanded
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }

  Widget _content(BuildContext context, ColorScheme scheme) {
    final semantic = Theme.of(context).extension<AppSemanticColors>()!;
    final Widget content;
    final color = switch (variant) {
      AppButtonVariant.primaryGradient => Colors.white,
      AppButtonVariant.secondary || AppButtonVariant.text => scheme.primary,
      AppButtonVariant.success => semantic.onSuccess,
      _ => scheme.onPrimary,
    };
    final textStyle = variant == AppButtonVariant.primaryGradient
        ? Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          )
        : null;
    if (isLoading) {
      content = SizedBox(
        key: const ValueKey('loading'),
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2, color: color),
      );
    } else if (isSuccess) {
      content = Row(
        key: const ValueKey('success'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_rounded, color: color),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              successLabel!,
              textAlign: TextAlign.center,
              style: textStyle,
            ),
          ),
        ],
      );
    } else {
      final labelWidget = Text(
        label,
        textAlign: TextAlign.center,
        style: textStyle,
      );
      content = icon == null
          ? KeyedSubtree(key: const ValueKey('label'), child: labelWidget)
          : Row(
              key: const ValueKey('action'),
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 10),
                Flexible(child: labelWidget),
              ],
            );
    }
    final duration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 200);
    return AnimatedSize(
      duration: duration,
      child: AnimatedSwitcher(duration: duration, child: content),
    );
  }
}
