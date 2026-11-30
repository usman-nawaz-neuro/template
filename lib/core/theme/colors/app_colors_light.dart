import 'package:flutter/material.dart';

/// Raw light palette. Only `app_colors.dart` may import this file.
abstract final class AppColorsLight {
  const AppColorsLight._();

  static const brandPrimary = Color(0xFFD6A95D);
  static const brandPrimaryLight = Color(0xFFE6CA9A);
  static const brandPrimaryDark = Color(0xFFC48E32);
  static const brandSecondary = Color(0xFF7A5C6E);
  static const brandSecondaryLight = Color(0xFF977589);
  static const brandSecondaryDark = Color(0xFF624A58);

  static const white = Color(0xFFFFFFFF);
  static const grey50 = Color(0xFFFAF9F7);
  static const grey100 = Color(0xFFF1EEE9);
  static const grey200 = Color(0xFFE3DED7);
  static const grey300 = Color(0xFFCFC8BF);
  static const grey400 = Color(0xFFA8A19A);
  static const grey500 = Color(0xFF7C766F);
  static const grey600 = Color(0xFF5A554F);
  static const grey800 = Color(0xFF262320);
  static const grey900 = Color(0xFF15130F);

  static const green = Color(0xFF2E9E5B);
  static const amber = Color(0xFFE0A32E);
  static const red = Color(0xFFD9453C);
  static const blue = Color(0xFF3B7DD8);

  static const transparent = Color(0x00000000);
  static const scrim = Color(0x66000000);
  static const shadow = Color(0x1A15130F);
}
