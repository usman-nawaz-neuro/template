import 'dart:convert';

import 'package:flutter/foundation.dart';

enum LogLevel { verbose, debug, info, warning, error, none }

/// Silent in release, and [redact] masks secrets before anything is printed.
abstract final class AppLogger {
  const AppLogger._();

  static LogLevel minLevel = kDebugMode ? LogLevel.debug : LogLevel.none;

  static int maxValueLength = 2000;

  /// Hook for crash reporting, e.g. Crashlytics `recordError`.
  static void Function(String message, Object? error, StackTrace? stackTrace)?
  onError;

  static const Set<String> secretKeys = {
    'authorization',
    'cookie',
    'set-cookie',
    'x-api-key',
    'api_key',
    'password',
    'current_password',
    'new_password',
    'confirm_password',
    'token',
    'access_token',
    'refresh_token',
    'id_token',
    'secret',
    'client_secret',
    'otp',
    'pin',
    'card_number',
    'cvv',
  };

  static void v(String message) => _log(LogLevel.verbose, '💬', message);

  static void d(String message) => _log(LogLevel.debug, '🔍', message);

  static void i(String message) => _log(LogLevel.info, 'ℹ️', message);

  static void w(String message) => _log(LogLevel.warning, '⚠️', message);

  static void e(String message, [Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.error, '🛑', message);
    if (error != null) _log(LogLevel.error, '🛑', '  cause: $error');
    onError?.call(message, error, stackTrace);
  }

  static void _log(LogLevel level, String badge, String message) {
    if (minLevel == LogLevel.none || level.index < minLevel.index) return;
    debugPrint('$badge $message');
  }

  static Object? redact(Object? value, {int depth = 0}) {
    if (depth > 6) return '<…>';

    if (value is Map) {
      return value.map((key, dynamic v) {
        if (secretKeys.contains(key.toString().toLowerCase())) {
          return MapEntry(key, '***');
        }
        return MapEntry(key, redact(v, depth: depth + 1));
      });
    }

    if (value is List) {
      return value.map((dynamic v) => redact(v, depth: depth + 1)).toList();
    }

    if (value is String) {
      final trimmed = value.trim();
      if ((trimmed.startsWith('{') && trimmed.endsWith('}')) ||
          (trimmed.startsWith('[') && trimmed.endsWith(']'))) {
        try {
          return redact(jsonDecode(trimmed), depth: depth + 1);
        } catch (_) {}
      }
      return _truncate(value);
    }

    return value;
  }

  static String format(Object? value) {
    if (value == null) return 'null';
    final safe = redact(value);
    try {
      return _truncate(const JsonEncoder.withIndent('  ').convert(safe));
    } catch (_) {
      return _truncate(safe.toString());
    }
  }

  static String _truncate(String text) => text.length <= maxValueLength
      ? text
      : '${text.substring(0, maxValueLength)}… (${text.length} chars)';
}
