import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:template/core/theme/colors/app_colors.dart';

abstract final class AppShadows {
  const AppShadows._();

  static List<BoxShadow> card(AppColors c) => [
    BoxShadow(color: c.shadow, blurRadius: 12.r, offset: Offset(0, 4.r)),
  ];

  static List<BoxShadow> floating(AppColors c) => [
    BoxShadow(color: c.shadow, blurRadius: 24.r, offset: Offset(0, 8.r)),
  ];
}
