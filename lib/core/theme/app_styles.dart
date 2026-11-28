import 'package:flutter/material.dart';

/// Shared typography metrics; colors are supplied by the active theme.
abstract final class AppStyles {
  static const String arabicFontFamily = 'Cairo';
  static const String englishFontFamily = 'Inter';

  static TextTheme textTheme({required String fontFamily}) {
    TextStyle style(double size, FontWeight weight, double height) => TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      height: height,
    );

    return TextTheme(
      displayLarge: style(32, FontWeight.w700, 40 / 32),
      headlineLarge: style(24, FontWeight.w700, 32 / 24),
      headlineMedium: style(20, FontWeight.w600, 28 / 20),
      titleLarge: style(18, FontWeight.w600, 26 / 18),
      titleMedium: style(16, FontWeight.w600, 24 / 16),
      bodyLarge: style(16, FontWeight.w400, 24 / 16),
      bodyMedium: style(14, FontWeight.w400, 20 / 14),
      labelLarge: style(14, FontWeight.w600, 20 / 14),
      labelSmall: style(12, FontWeight.w500, 16 / 12),
    );
  }

  // Legacy named styles remain available to existing screens.
  static const TextStyle font24Bold = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: arabicFontFamily,
  );
  static const TextStyle font20Bold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    fontFamily: arabicFontFamily,
  );
  static const TextStyle font16Medium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    fontFamily: arabicFontFamily,
  );
  static const TextStyle font14Regular = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontFamily: arabicFontFamily,
  );
  static const TextStyle font14Medium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontFamily: arabicFontFamily,
  );
  static const TextStyle font14BoldWhite = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    fontFamily: arabicFontFamily,
    color: Colors.white,
  );
  static const TextStyle font12Regular = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontFamily: arabicFontFamily,
  );
}
