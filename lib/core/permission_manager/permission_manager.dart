import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:template/core/permission_manager/app_permission.dart';
import 'package:template/core/permission_manager/permission_dialog.dart';
import 'package:template/core/permission_manager/permission_outcome.dart';
import 'package:template/core/utils/app_logger.dart';

/// The only file that imports permission_handler.
abstract final class PermissionManager {
  const PermissionManager._();

  /// Current state, never prompts.
  static Future<PermissionOutcome> check(AppPermission permission) async {
    try {
      return _toOutcome(await _resolve(permission).status);
    } catch (e) {
      AppLogger.w('Permission check(${permission.label}) failed: $e');
      return PermissionOutcome.denied;
    }
  }

  /// Shows the system prompt unless already granted or permanently denied.
  static Future<PermissionOutcome> request(AppPermission permission) async {
    final current = await check(permission);
    if (current.isUsable || current.needsSettings) return current;
    try {
      return _toOutcome(await _resolve(permission).request());
    } catch (e) {
      AppLogger.w('Permission request(${permission.label}) failed: $e');
      return PermissionOutcome.denied;
    }
  }

  /// Requests, and shows the open-settings dialog when it can't be granted.
  /// Returns true only when the feature may proceed.
  static Future<bool> ensure(
    BuildContext context,
    AppPermission permission, {
    bool showDialogOnDenied = false,
  }) async {
    final outcome = await request(permission);
    if (outcome.isUsable) return true;
    if (!outcome.needsSettings && !showDialogOnDenied) return false;
    if (context.mounted) await showPermissionDeniedDialog(context, permission);
    return false;
  }

  static Future<bool> openSettings() => openAppSettings();

  static Permission _resolve(AppPermission permission) => switch (permission) {
    AppPermission.camera => Permission.camera,
    AppPermission.microphone => Permission.microphone,
    AppPermission.photos => Permission.photos,
    AppPermission.location => Permission.locationWhenInUse,
    AppPermission.notification => Permission.notification,
  };

  static PermissionOutcome _toOutcome(PermissionStatus status) {
    if (status.isGranted) return PermissionOutcome.granted;
    if (status.isLimited) return PermissionOutcome.limited;
    if (status.isPermanentlyDenied) return PermissionOutcome.permanentlyDenied;
    if (status.isRestricted) return PermissionOutcome.restricted;
    return PermissionOutcome.denied;
  }
}
