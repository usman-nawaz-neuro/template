import 'package:flutter/material.dart';

import 'package:template/core/theme/colors/app_colors_dark.dart';
import 'package:template/core/theme/colors/app_colors_light.dart';

/// Semantic colour roles, read only through `context.colors`. Every field is
/// required, so light and dark can never define different keys.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color scaffoldBackground;

  final Color surface;

  final Color surfaceVariant;

  final Color overlay;

  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;

  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;

  final Color textInverse;

  final Color buttonPrimaryBackground;
  final Color buttonPrimaryForeground;
  final Color buttonSecondaryBackground;
  final Color buttonSecondaryForeground;
  final Color buttonBorder;
  final Color buttonDisabledBackground;
  final Color buttonDisabledForeground;

  final Color inputFill;
  final Color inputBorder;
  final Color inputBorderFocused;
  final Color inputBorderError;
  final Color inputHint;
  final Color inputIcon;

  final Color iconPrimary;
  final Color iconSecondary;
  final Color divider;
  final Color shadow;
  final Color skeletonBase;
  final Color skeletonHighlight;

  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  final Color onStatus;

  const AppColors({
    required this.scaffoldBackground,
    required this.surface,
    required this.surfaceVariant,
    required this.overlay,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textInverse,
    required this.buttonPrimaryBackground,
    required this.buttonPrimaryForeground,
    required this.buttonSecondaryBackground,
    required this.buttonSecondaryForeground,
    required this.buttonBorder,
    required this.buttonDisabledBackground,
    required this.buttonDisabledForeground,
    required this.inputFill,
    required this.inputBorder,
    required this.inputBorderFocused,
    required this.inputBorderError,
    required this.inputHint,
    required this.inputIcon,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.divider,
    required this.shadow,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.onStatus,
  });

  static const light = AppColors(
    scaffoldBackground: AppColorsLight.grey50,
    surface: AppColorsLight.white,
    surfaceVariant: AppColorsLight.grey100,
    overlay: AppColorsLight.scrim,

    primary: AppColorsLight.brandPrimary,
    onPrimary: AppColorsLight.grey900,
    secondary: AppColorsLight.brandSecondary,
    onSecondary: AppColorsLight.white,

    textPrimary: AppColorsLight.grey900,
    textSecondary: AppColorsLight.grey600,
    textTertiary: AppColorsLight.grey500,
    textDisabled: AppColorsLight.grey400,
    textInverse: AppColorsLight.white,

    buttonPrimaryBackground: AppColorsLight.brandPrimary,
    buttonPrimaryForeground: AppColorsLight.grey900,
    buttonSecondaryBackground: AppColorsLight.transparent,
    buttonSecondaryForeground: AppColorsLight.brandSecondary,
    buttonBorder: AppColorsLight.brandSecondary,
    buttonDisabledBackground: AppColorsLight.grey200,
    buttonDisabledForeground: AppColorsLight.grey400,

    inputFill: AppColorsLight.white,
    inputBorder: AppColorsLight.grey300,
    inputBorderFocused: AppColorsLight.brandPrimary,
    inputBorderError: AppColorsLight.red,
    inputHint: AppColorsLight.grey400,
    inputIcon: AppColorsLight.grey500,

    iconPrimary: AppColorsLight.grey800,
    iconSecondary: AppColorsLight.grey500,
    divider: AppColorsLight.grey200,
    shadow: AppColorsLight.shadow,
    skeletonBase: AppColorsLight.grey200,
    skeletonHighlight: AppColorsLight.grey100,

    success: AppColorsLight.green,
    warning: AppColorsLight.amber,
    error: AppColorsLight.red,
    info: AppColorsLight.blue,
    onStatus: AppColorsLight.white,
  );

  static const dark = AppColors(
    scaffoldBackground: AppColorsDark.background,
    surface: AppColorsDark.surface,
    surfaceVariant: AppColorsDark.surfaceVariant,
    overlay: AppColorsDark.scrim,

    primary: AppColorsDark.brandPrimary,
    onPrimary: AppColorsDark.grey900,
    secondary: AppColorsDark.brandSecondaryLight,
    onSecondary: AppColorsDark.grey900,

    textPrimary: AppColorsDark.grey50,
    textSecondary: AppColorsDark.grey300,
    textTertiary: AppColorsDark.grey400,
    textDisabled: AppColorsDark.grey600,
    textInverse: AppColorsDark.grey900,

    buttonPrimaryBackground: AppColorsDark.brandPrimary,
    buttonPrimaryForeground: AppColorsDark.grey900,
    buttonSecondaryBackground: AppColorsDark.transparent,
    buttonSecondaryForeground: AppColorsDark.brandPrimaryLight,
    buttonBorder: AppColorsDark.brandPrimaryLight,
    buttonDisabledBackground: AppColorsDark.surfaceVariant,
    buttonDisabledForeground: AppColorsDark.grey600,

    inputFill: AppColorsDark.surface,
    inputBorder: AppColorsDark.border,
    inputBorderFocused: AppColorsDark.brandPrimary,
    inputBorderError: AppColorsDark.red,
    inputHint: AppColorsDark.grey500,
    inputIcon: AppColorsDark.grey400,

    iconPrimary: AppColorsDark.grey100,
    iconSecondary: AppColorsDark.grey400,
    divider: AppColorsDark.border,
    shadow: AppColorsDark.shadow,
    skeletonBase: AppColorsDark.surfaceVariant,
    skeletonHighlight: AppColorsDark.border,

    success: AppColorsDark.green,
    warning: AppColorsDark.amber,
    error: AppColorsDark.red,
    info: AppColorsDark.blue,
    onStatus: AppColorsDark.grey900,
  );

  @override
  AppColors copyWith({
    Color? scaffoldBackground,
    Color? surface,
    Color? surfaceVariant,
    Color? overlay,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? textInverse,
    Color? buttonPrimaryBackground,
    Color? buttonPrimaryForeground,
    Color? buttonSecondaryBackground,
    Color? buttonSecondaryForeground,
    Color? buttonBorder,
    Color? buttonDisabledBackground,
    Color? buttonDisabledForeground,
    Color? inputFill,
    Color? inputBorder,
    Color? inputBorderFocused,
    Color? inputBorderError,
    Color? inputHint,
    Color? inputIcon,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? divider,
    Color? shadow,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
    Color? onStatus,
  }) {
    return AppColors(
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      overlay: overlay ?? this.overlay,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      textInverse: textInverse ?? this.textInverse,
      buttonPrimaryBackground:
          buttonPrimaryBackground ?? this.buttonPrimaryBackground,
      buttonPrimaryForeground:
          buttonPrimaryForeground ?? this.buttonPrimaryForeground,
      buttonSecondaryBackground:
          buttonSecondaryBackground ?? this.buttonSecondaryBackground,
      buttonSecondaryForeground:
          buttonSecondaryForeground ?? this.buttonSecondaryForeground,
      buttonBorder: buttonBorder ?? this.buttonBorder,
      buttonDisabledBackground:
          buttonDisabledBackground ?? this.buttonDisabledBackground,
      buttonDisabledForeground:
          buttonDisabledForeground ?? this.buttonDisabledForeground,
      inputFill: inputFill ?? this.inputFill,
      inputBorder: inputBorder ?? this.inputBorder,
      inputBorderFocused: inputBorderFocused ?? this.inputBorderFocused,
      inputBorderError: inputBorderError ?? this.inputBorderError,
      inputHint: inputHint ?? this.inputHint,
      inputIcon: inputIcon ?? this.inputIcon,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      divider: divider ?? this.divider,
      shadow: shadow ?? this.shadow,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
      onStatus: onStatus ?? this.onStatus,
    );
  }

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      scaffoldBackground: Color.lerp(
        scaffoldBackground,
        other.scaffoldBackground,
        t,
      )!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textInverse: Color.lerp(textInverse, other.textInverse, t)!,
      buttonPrimaryBackground: Color.lerp(
        buttonPrimaryBackground,
        other.buttonPrimaryBackground,
        t,
      )!,
      buttonPrimaryForeground: Color.lerp(
        buttonPrimaryForeground,
        other.buttonPrimaryForeground,
        t,
      )!,
      buttonSecondaryBackground: Color.lerp(
        buttonSecondaryBackground,
        other.buttonSecondaryBackground,
        t,
      )!,
      buttonSecondaryForeground: Color.lerp(
        buttonSecondaryForeground,
        other.buttonSecondaryForeground,
        t,
      )!,
      buttonBorder: Color.lerp(buttonBorder, other.buttonBorder, t)!,
      buttonDisabledBackground: Color.lerp(
        buttonDisabledBackground,
        other.buttonDisabledBackground,
        t,
      )!,
      buttonDisabledForeground: Color.lerp(
        buttonDisabledForeground,
        other.buttonDisabledForeground,
        t,
      )!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      inputBorder: Color.lerp(inputBorder, other.inputBorder, t)!,
      inputBorderFocused: Color.lerp(
        inputBorderFocused,
        other.inputBorderFocused,
        t,
      )!,
      inputBorderError: Color.lerp(
        inputBorderError,
        other.inputBorderError,
        t,
      )!,
      inputHint: Color.lerp(inputHint, other.inputHint, t)!,
      inputIcon: Color.lerp(inputIcon, other.inputIcon, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconSecondary: Color.lerp(iconSecondary, other.iconSecondary, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
      onStatus: Color.lerp(onStatus, other.onStatus, t)!,
    );
  }
}
