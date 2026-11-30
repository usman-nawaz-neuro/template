import 'package:flutter/material.dart';

import 'package:template/core/theme/theme_x.dart';

enum AppSnackBarType { info, success, error }

void showAppSnackBar(
  BuildContext context, {
  required String message,
  AppSnackBarType type = AppSnackBarType.info,
}) {
  final colors = context.colors;
  final background = switch (type) {
    AppSnackBarType.info => colors.textPrimary,
    AppSnackBarType.success => colors.success,
    AppSnackBarType.error => colors.error,
  };
  final foreground = type == AppSnackBarType.info
      ? colors.textInverse
      : colors.onStatus;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: background,
        content: Text(
          message,
          style: context.text.bodyMedium?.copyWith(color: foreground),
        ),
      ),
    );
}
