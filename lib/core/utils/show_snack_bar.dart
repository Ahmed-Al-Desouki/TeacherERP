import 'package:flutter/material.dart';

import '../theme/app_semantic_colors.dart';

enum AppSnackBarType { success, error, warning, info }

void showAppSnackBar(
  BuildContext context, {
  required String message,
  AppSnackBarType type = AppSnackBarType.info,
  Duration duration = const Duration(seconds: 3),
}) {
  final messenger = ScaffoldMessenger.of(context);
  final theme = Theme.of(context);
  final colors = theme.extension<AppSemanticColors>();
  final (background, foreground, icon) = switch (type) {
    AppSnackBarType.success => (
      colors?.success ?? theme.colorScheme.tertiary,
      colors?.onSuccess ?? theme.colorScheme.onTertiary,
      Icons.check_circle_outline_rounded,
    ),
    AppSnackBarType.error => (
      theme.colorScheme.error,
      theme.colorScheme.onError,
      Icons.error_outline_rounded,
    ),
    AppSnackBarType.warning => (
      colors?.warning ?? theme.colorScheme.secondary,
      colors?.onWarning ?? theme.colorScheme.onSecondary,
      Icons.warning_amber_rounded,
    ),
    AppSnackBarType.info => (
      colors?.info ?? theme.colorScheme.primary,
      colors?.onInfo ?? theme.colorScheme.onPrimary,
      Icons.info_outline_rounded,
    ),
  };

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        dismissDirection: DismissDirection.horizontal,
        duration: duration,
        elevation: 8,
        backgroundColor: background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 12),
        content: Directionality(
          textDirection: Directionality.of(context),
          child: Row(
            children: [
              Icon(icon, color: foreground, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
}
