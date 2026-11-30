/// Safe readers for decoded JSON. Models never use `as`; every field goes
/// through one of these so a null or a numeric string cannot blank a screen.
abstract final class Json {
  const Json._();

  static String str(Object? value, {String fallback = ''}) {
    if (value == null) return fallback;
    if (value is String) return value;
    return value.toString();
  }

  static String? strOrNull(Object? value) {
    if (value == null) return null;
    final text = value is String ? value : value.toString();
    return text.trim().isEmpty ? null : text;
  }

  static int integer(Object? value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim()) ?? fallback;
    return fallback;
  }

  static int? intOrNull(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim());
    return null;
  }

  static double number(Object? value, {double fallback = 0}) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim()) ?? fallback;
    return fallback;
  }

  static bool boolean(Object? value, {bool fallback = false}) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final text = value.trim().toLowerCase();
      if (text == 'true' || text == '1' || text == 'yes') return true;
      if (text == 'false' || text == '0' || text == 'no') return false;
    }
    return fallback;
  }

  static DateTime? dateOrNull(Object? value) {
    if (value is DateTime) return value;
    if (value is int) {
      // 10 digits are seconds, 13 are milliseconds.
      return DateTime.fromMillisecondsSinceEpoch(
        value < 100000000000 ? value * 1000 : value,
      );
    }
    if (value is String && value.trim().isNotEmpty) {
      return DateTime.tryParse(value.trim());
    }
    return null;
  }

  static Map<String, dynamic> map(Object? value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return const {};
  }

  static List<T> list<T>(
    Object? value,
    T Function(Map<String, dynamic> json) fromJson,
  ) {
    if (value is! List) return const [];
    final result = <T>[];
    for (final entry in value) {
      if (entry is Map) result.add(fromJson(Map<String, dynamic>.from(entry)));
    }
    return result;
  }

  static List<String> strList(Object? value) {
    if (value is! List) return const [];
    return value
        .where((e) => e != null)
        .map((e) => e is String ? e : e.toString())
        .where((e) => e.trim().isNotEmpty)
        .toList();
  }
}
