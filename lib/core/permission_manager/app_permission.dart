import 'package:flutter/material.dart';

/// Only the permissions the app asks for. Each case needs a matching
/// AndroidManifest / Info.plist / Podfile entry, so remove unused ones.
enum AppPermission { camera, microphone, photos, location, notification }

extension AppPermissionCopy on AppPermission {
  String get label => switch (this) {
    AppPermission.camera => 'Camera',
    AppPermission.microphone => 'Microphone',
    AppPermission.photos => 'Photos',
    AppPermission.location => 'Location',
    AppPermission.notification => 'Notifications',
  };

  IconData get icon => switch (this) {
    AppPermission.camera => Icons.photo_camera_outlined,
    AppPermission.microphone => Icons.mic_none_outlined,
    AppPermission.photos => Icons.photo_library_outlined,
    AppPermission.location => Icons.location_on_outlined,
    AppPermission.notification => Icons.notifications_none_outlined,
  };

  String get settingsMessage =>
      '$label access is turned off. You can allow it in Settings.';
}
