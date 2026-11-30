import 'package:flutter/material.dart';

import 'package:template/core/theme/app_dimens.dart';
import 'package:template/core/theme/colors/app_colors.dart';

extension ThemeX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;

  AppDimens get dimens => Theme.of(this).extension<AppDimens>()!;

  TextTheme get text => Theme.of(this).textTheme;

  ColorScheme get scheme => Theme.of(this).colorScheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
