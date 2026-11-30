import 'package:flutter/material.dart';

/// Raw dark palette. Only `app_colors.dart` may import this file.
abstract final class AppColorsDark {
  const AppColorsDark._();

  static const brandPrimary = Color(0xFFD6A95D);
  static const brandPrimaryLight = Color(0xFFE6CA9A);
  static const brandSecondaryLight = Color(0xFF977589);

  static const background = Color(0xFF141416);
  static const surface = Color(0xFF1E1F22);
  static const surfaceVariant = Color(0xFF2A2C30);
  static const border = Color(0xFF3A3D42);

  static const grey50 = Color(0xFFFAF9F7);
  static const grey100 = Color(0xFFF1EEE9);
  static const grey300 = Color(0xFFCFC8BF);
  static const grey400 = Color(0xFFA8A19A);
  static const grey500 = Color(0xFF7C766F);
  static const grey600 = Color(0xFF5A554F);
  static const grey900 = Color(0xFF15130F);

  static const green = Color(0xFF6FCF97);
  static const amber = Color(0xFFF2C46B);
  static const red = Color(0xFFEF8A84);
  static const blue = Color(0xFF7FAEEE);

  static const transparent = Color(0x00000000);
  static const scrim = Color(0xB3000000);
  static const shadow = Color(0x66000000);
}
