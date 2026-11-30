import 'package:flutter/material.dart';

import 'package:template/core/multi_screen_widgets/app_primary_button/app_primary_button.dart';
import 'package:template/core/permission_manager/app_permission.dart';
import 'package:template/core/permission_manager/permission_manager.dart';
import 'package:template/core/theme/theme_x.dart';

/// Resolves to true when the user chose to open settings.
Future<bool> showPermissionDeniedDialog(
  BuildContext context,
  AppPermission permission, {
  String? title,
  String? message,
}) async {
  final openSettings = await showDialog<bool>(
    context: context,
    builder: (_) => PermissionDeniedDialog(
      permission: permission,
      title: title,
      message: message,
    ),
  );
  if (openSettings ?? false) await PermissionManager.openSettings();
  return openSettings ?? false;
}

class PermissionDeniedDialog extends StatelessWidget {
  final AppPermission permission;
  final String? title;
  final String? message;

  const PermissionDeniedDialog({
    super.key,
    required this.permission,
    this.title,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Dialog(
      child: Padding(
        padding: EdgeInsets.all(dimens.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              permission.icon,
              size: dimens.xxl,
              color: context.colors.primary,
            ),
            SizedBox(height: dimens.md),
            Text(
              title ?? '${permission.label} permission needed',
              textAlign: TextAlign.center,
              style: context.text.titleLarge,
            ),
            SizedBox(height: dimens.sm),
            Text(
              message ?? permission.settingsMessage,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium,
            ),
            SizedBox(height: dimens.lg),
            Row(
              children: [
                Expanded(
                  child: AppPrimaryButton(
                    label: 'Cancel',
                    variant: AppButtonVariant.secondary,
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                ),
                SizedBox(width: dimens.sm),
                Expanded(
                  child: AppPrimaryButton(
                    label: 'Settings',
                    onPressed: () => Navigator.of(context).pop(true),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
