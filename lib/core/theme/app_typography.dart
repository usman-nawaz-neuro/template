import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:template/core/theme/colors/app_colors.dart';

/// The only place a font family is named. Once the .ttf files are bundled and
/// declared in pubspec.yaml, set [bundledFamily] to stop the runtime download.
abstract final class AppFonts {
  const AppFonts._();

  static String? bundledFamily;

  static TextStyle style({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    final family = bundledFamily;
    if (family != null) {
      return TextStyle(
        fontFamily: family,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}

/// All fifteen Material slots are filled, so nothing falls back to Roboto.
/// Widgets read these through `context.text`.
abstract final class AppTypography {
  const AppTypography._();

  static TextTheme textTheme(AppColors c) => TextTheme(
    displayLarge: _s(40, FontWeight.w700, c.textPrimary, 1.15),
    displayMedium: _s(34, FontWeight.w700, c.textPrimary, 1.18),
    displaySmall: _s(28, FontWeight.w600, c.textPrimary, 1.2),
    headlineLarge: _s(24, FontWeight.w600, c.textPrimary, 1.25),
    headlineMedium: _s(20, FontWeight.w600, c.textPrimary, 1.3),
    headlineSmall: _s(18, FontWeight.w600, c.textPrimary, 1.3),
    titleLarge: _s(18, FontWeight.w600, c.textPrimary, 1.35),
    titleMedium: _s(16, FontWeight.w600, c.textPrimary, 1.4),
    titleSmall: _s(14, FontWeight.w600, c.textSecondary, 1.4),
    bodyLarge: _s(16, FontWeight.w400, c.textPrimary, 1.5),
    bodyMedium: _s(14, FontWeight.w400, c.textPrimary, 1.5),
    bodySmall: _s(12, FontWeight.w400, c.textSecondary, 1.45),
    labelLarge: _s(16, FontWeight.w600, c.textPrimary, 1.2),
    labelMedium: _s(13, FontWeight.w500, c.textSecondary, 1.2),
    labelSmall: _s(11, FontWeight.w500, c.textTertiary, 1.2, 0.4),
  );

  static TextStyle _s(
    double size,
    FontWeight weight,
    Color color,
    double height, [
    double? letterSpacing,
  ]) => AppFonts.style(
    fontSize: size.r,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}
