enum PermissionOutcome {
  granted,
  limited,
  denied,
  permanentlyDenied,
  restricted;

  bool get isUsable =>
      this == PermissionOutcome.granted || this == PermissionOutcome.limited;

  /// The OS won't prompt again; only app settings can change it.
  bool get needsSettings =>
      this == PermissionOutcome.permanentlyDenied ||
      this == PermissionOutcome.restricted;
}
