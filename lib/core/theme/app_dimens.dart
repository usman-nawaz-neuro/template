import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Spacing, radius, size and motion tokens: `context.dimens.md`.
@immutable
class AppDimens extends ThemeExtension<AppDimens> {
  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;

  final double screenPadding;

  final double radiusSm;
  final double radiusMd;
  final double radiusLg;

  final double radiusPill;

  final double borderWidth;
  final double borderWidthFocused;

  final double iconSm;
  final double iconMd;
  final double iconLg;
  final double buttonHeight;
  final double inputHeight;

  final Duration durationFast;
  final Duration durationNormal;
  final Duration durationSlow;

  const AppDimens({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.screenPadding,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusPill,
    required this.borderWidth,
    required this.borderWidthFocused,
    required this.iconSm,
    required this.iconMd,
    required this.iconLg,
    required this.buttonHeight,
    required this.inputHeight,
    required this.durationFast,
    required this.durationNormal,
    required this.durationSlow,
  });

  static const design = AppDimens(
    xxs: 2,
    xs: 4,
    sm: 8,
    md: 16,
    lg: 24,
    xl: 32,
    xxl: 48,
    screenPadding: 20,
    radiusSm: 6,
    radiusMd: 12,
    radiusLg: 20,
    radiusPill: 999,
    borderWidth: 1,
    borderWidthFocused: 1.5,
    iconSm: 16,
    iconMd: 24,
    iconLg: 32,
    buttonHeight: 52,
    inputHeight: 52,
    durationFast: Duration(milliseconds: 150),
    durationNormal: Duration(milliseconds: 250),
    durationSlow: Duration(milliseconds: 400),
  );

  /// Must be built inside `ScreenUtilInit`, because `.r` needs it.
  factory AppDimens.scaled() => AppDimens(
    xxs: 2.r,
    xs: 4.r,
    sm: 8.r,
    md: 16.r,
    lg: 24.r,
    xl: 32.r,
    xxl: 48.r,
    screenPadding: 20.r,
    radiusSm: 6.r,
    radiusMd: 12.r,
    radiusLg: 20.r,
    radiusPill: 999,
    borderWidth: 1.r,
    borderWidthFocused: 1.5.r,
    iconSm: 16.r,
    iconMd: 24.r,
    iconLg: 32.r,
    buttonHeight: 52.r,
    inputHeight: 52.r,
    durationFast: const Duration(milliseconds: 150),
    durationNormal: const Duration(milliseconds: 250),
    durationSlow: const Duration(milliseconds: 400),
  );

  @override
  AppDimens copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? screenPadding,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusPill,
    double? borderWidth,
    double? borderWidthFocused,
    double? iconSm,
    double? iconMd,
    double? iconLg,
    double? buttonHeight,
    double? inputHeight,
    Duration? durationFast,
    Duration? durationNormal,
    Duration? durationSlow,
  }) {
    return AppDimens(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      screenPadding: screenPadding ?? this.screenPadding,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusPill: radiusPill ?? this.radiusPill,
      borderWidth: borderWidth ?? this.borderWidth,
      borderWidthFocused: borderWidthFocused ?? this.borderWidthFocused,
      iconSm: iconSm ?? this.iconSm,
      iconMd: iconMd ?? this.iconMd,
      iconLg: iconLg ?? this.iconLg,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      inputHeight: inputHeight ?? this.inputHeight,
      durationFast: durationFast ?? this.durationFast,
      durationNormal: durationNormal ?? this.durationNormal,
      durationSlow: durationSlow ?? this.durationSlow,
    );
  }

  @override
  AppDimens lerp(covariant AppDimens? other, double t) {
    if (other == null) return this;
    double d(double a, double b) => a + (b - a) * t;
    return AppDimens(
      xxs: d(xxs, other.xxs),
      xs: d(xs, other.xs),
      sm: d(sm, other.sm),
      md: d(md, other.md),
      lg: d(lg, other.lg),
      xl: d(xl, other.xl),
      xxl: d(xxl, other.xxl),
      screenPadding: d(screenPadding, other.screenPadding),
      radiusSm: d(radiusSm, other.radiusSm),
      radiusMd: d(radiusMd, other.radiusMd),
      radiusLg: d(radiusLg, other.radiusLg),
      radiusPill: d(radiusPill, other.radiusPill),
      borderWidth: d(borderWidth, other.borderWidth),
      borderWidthFocused: d(borderWidthFocused, other.borderWidthFocused),
      iconSm: d(iconSm, other.iconSm),
      iconMd: d(iconMd, other.iconMd),
      iconLg: d(iconLg, other.iconLg),
      buttonHeight: d(buttonHeight, other.buttonHeight),
      inputHeight: d(inputHeight, other.inputHeight),
      durationFast: t < 0.5 ? durationFast : other.durationFast,
      durationNormal: t < 0.5 ? durationNormal : other.durationNormal,
      durationSlow: t < 0.5 ? durationSlow : other.durationSlow,
    );
  }
}
