import 'package:flutter_dotenv/flutter_dotenv.dart';

class MissingConfigException implements Exception {
  final List<String> missingKeys;

  const MissingConfigException(this.missingKeys);

  @override
  String toString() =>
      'MissingConfigException: .env is missing ${missingKeys.join(', ')}';
}

/// Throws on a missing key at startup instead of launching a half-broken app.
abstract final class AppConfig {
  const AppConfig._();

  static const requiredKeys = <String>['APP_NAME', 'BASE_URL'];

  static Future<void> load() async {
    await dotenv.load(fileName: '.env');
    final missing = requiredKeys
        .where((key) => (dotenv.env[key] ?? '').trim().isEmpty)
        .toList();
    if (missing.isNotEmpty) throw MissingConfigException(missing);
  }

  static String get appName => _require('APP_NAME');

  static String get baseUrl => _require('BASE_URL');

  static bool get verboseLogging => _flag('VERBOSE_LOGGING');

  static String raw(String key) => (dotenv.env[key] ?? '').trim();

  static String _require(String key) {
    final value = raw(key);
    if (value.isEmpty) throw MissingConfigException([key]);
    return value;
  }

  static bool _flag(String key) =>
      const {'true', '1', 'yes'}.contains(raw(key).toLowerCase());
}
