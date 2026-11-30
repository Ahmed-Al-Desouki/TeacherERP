import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_semantic_colors.dart';
import 'app_styles.dart';

abstract final class AppTheme {
  static ThemeData get lightTheme => themeFor(Brightness.light);
  static ThemeData get darkTheme => themeFor(Brightness.dark);

  static ThemeData themeFor(Brightness brightness, {Locale? locale}) {
    final isDark = brightness == Brightness.dark;
    final isArabic = locale?.languageCode == 'ar';
    final primary = isDark ? AppColors.darkPrimary : AppColors.primary;
    final primaryContainer = isDark
        ? AppColors.darkPrimaryContainer
        : AppColors.primaryContainer;
    final secondary = isDark ? AppColors.darkSecondary : AppColors.secondary;
    final secondaryContainer = isDark
        ? AppColors.darkSecondaryContainer
        : AppColors.secondaryContainer;
    final surface = isDark ? AppColors.darkSurface : AppColors.surface;
    final background = isDark
        ? AppColors.darkBackground
        : AppColors.scaffoldBackground;
    final surfaceVariant = isDark
        ? AppColors.darkSurfaceVariant
        : AppColors.surfaceVariant;
    final text = isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;
    final textSecondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.textSecondary;
    final outline = isDark ? AppColors.darkBorder : AppColors.border;

    final scheme =
        ColorScheme.fromSeed(
          seedColor: primary,
          brightness: brightness,
          surface: surface,
        ).copyWith(
          primary: primary,
          onPrimary: isDark ? AppColors.textPrimary : Colors.white,
          primaryContainer: primaryContainer,
          onPrimaryContainer: isDark
              ? AppColors.darkTextPrimary
              : AppColors.onPrimaryContainer,
          secondary: secondary,
          onSecondary: isDark ? AppColors.darkBackground : Colors.white,
          secondaryContainer: secondaryContainer,
          onSecondaryContainer: isDark
              ? AppColors.darkTextPrimary
              : AppColors.secondary,
          surface: surface,
          onSurface: text,
          surfaceContainerLowest: background,
          surfaceContainerLow: surfaceVariant,
          surfaceContainer: surface,
          surfaceContainerHigh: surfaceVariant,
          onSurfaceVariant: textSecondary,
          outline: outline,
          outlineVariant: outline,
          error: isDark ? AppColors.darkError : AppColors.error,
          onError: isDark ? AppColors.darkBackground : Colors.white,
        );

    final semanticColors = AppSemanticColors(
      success: isDark ? AppColors.darkSuccess : AppColors.success,
      onSuccess: AppColors.textPrimary,
      successContainer: isDark
          ? AppColors.darkSuccessContainer
          : AppColors.successContainer,
      warning: isDark ? AppColors.darkWarning : AppColors.warning,
      onWarning: isDark ? AppColors.darkBackground : Colors.white,
      warningContainer: isDark
          ? AppColors.darkWarningContainer
          : AppColors.warningContainer,
      info: isDark ? AppColors.darkInfo : AppColors.info,
      onInfo: isDark ? AppColors.darkBackground : Colors.white,
      infoContainer: isDark
          ? AppColors.darkInfoContainer
          : AppColors.infoContainer,
    );

    final fontFamily = isArabic ? AppStyles.arabicFontFamily : null;
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      fontFamilyFallback: isArabic ? const ['Arial'] : const ['Inter', 'Arial'],
      textTheme: AppStyles.textTheme(
        fontFamily: fontFamily ?? AppStyles.englishFontFamily,
      ).apply(bodyColor: text, displayColor: text),
      scaffoldBackgroundColor: background,
      canvasColor: surface,
      dividerColor: outline,
      extensions: <ThemeExtension<dynamic>>[semanticColors],
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        elevation: 0,
        titleTextStyle: base.textTheme.titleLarge,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: _inputBorder(outline),
        enabledBorder: _inputBorder(outline),
        focusedBorder: _inputBorder(primary, width: 1.5),
        errorBorder: _inputBorder(scheme.error),
        focusedErrorBorder: _inputBorder(scheme.error, width: 1.5),
        hintStyle: base.textTheme.bodyMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          elevation: 0,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: base.textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: base.textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          foregroundColor: scheme.primary,
          side: BorderSide(color: outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: base.textTheme.labelLarge,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: outline),
        ),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: surface,
        dialBackgroundColor: scheme.surfaceContainerHighest,
        dialHandColor: scheme.primary,
        entryModeIconColor: scheme.primary,
        hourMinuteColor: scheme.primaryContainer,
        hourMinuteTextColor: scheme.onPrimaryContainer,
        hourMinuteShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: outline),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );
}
