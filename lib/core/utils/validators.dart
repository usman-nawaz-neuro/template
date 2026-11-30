import 'package:flutter/widgets.dart';

class ValidationMessages {
  const ValidationMessages();

  String get required => 'This field is required.';

  String get email => 'Please enter a valid email address.';

  String minLength(int n) => 'Must be at least $n characters.';

  String maxLength(int n) => 'Must be at most $n characters.';

  String get password =>
      'Use 8+ characters with an uppercase letter, a lowercase letter, a number '
      'and a symbol.';

  String get passwordWhitespace => 'Passwords cannot contain spaces.';

  String get passwordMismatch => 'Passwords do not match.';

  String get name => 'Please enter a valid name.';

  String get phone => 'Please enter a valid phone number.';

  String get url => 'Please enter a valid URL.';

  String get numeric => 'Please enter numbers only.';

  String get integer => 'Please enter a whole number.';

  String otp(int length) => 'Enter the $length-digit code.';
}

/// One password policy: [signUp] when creating, [signIn] when entering, so
/// users who registered under an older policy are never locked out.
class PasswordPolicy {
  final int minLength;
  final int maxLength;
  final bool requireUppercase;
  final bool requireLowercase;
  final bool requireDigit;
  final bool requireSymbol;

  const PasswordPolicy({
    this.minLength = 8,
    this.maxLength = 64,
    this.requireUppercase = true,
    this.requireLowercase = true,
    this.requireDigit = true,
    this.requireSymbol = true,
  });

  static const signUp = PasswordPolicy();

  static const signIn = PasswordPolicy(
    minLength: 1,
    requireUppercase: false,
    requireLowercase: false,
    requireDigit: false,
    requireSymbol: false,
  );
}

/// Returns the error for a value, or null. Usable in a bloc or a
/// `TextFormField.validator`.
typedef Validator = String? Function(String? value);

abstract final class Validators {
  const Validators._();

  static ValidationMessages messages = const ValidationMessages();

  static Validator compose(List<Validator> validators) => (value) {
    for (final validate in validators) {
      final error = validate(value);
      if (error != null) return error;
    }
    return null;
  };

  static Validator when(bool Function() condition, Validator validator) =>
      (value) => condition() ? validator(value) : null;

  static Validator required({String? message}) =>
      (value) => (value == null || value.trim().isEmpty)
      ? (message ?? messages.required)
      : null;

  static Validator minLength(int length, {String? message}) => (value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    return text.length < length
        ? (message ?? messages.minLength(length))
        : null;
  };

  static Validator maxLength(int length, {String? message}) => (value) {
    final text = value?.trim() ?? '';
    return text.length > length
        ? (message ?? messages.maxLength(length))
        : null;
  };

  static Validator email({String? message}) => (value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return message ?? messages.email;
    if (text.length > 254) return message ?? messages.email;
    return _email.hasMatch(text) ? null : (message ?? messages.email);
  };

  static Validator password({
    PasswordPolicy policy = PasswordPolicy.signUp,
    String? message,
  }) => (value) {
    final text = value ?? '';
    if (text.isEmpty) return messages.required;
    if (text.contains(RegExp(r'\s'))) return messages.passwordWhitespace;
    if (text.length < policy.minLength || text.length > policy.maxLength) {
      return message ?? messages.password;
    }
    if (policy.requireUppercase && !text.contains(RegExp('[A-Z]'))) {
      return message ?? messages.password;
    }
    if (policy.requireLowercase && !text.contains(RegExp('[a-z]'))) {
      return message ?? messages.password;
    }
    if (policy.requireDigit && !text.contains(RegExp(r'\d'))) {
      return message ?? messages.password;
    }
    if (policy.requireSymbol && !text.contains(RegExp(r'[^A-Za-z0-9]'))) {
      return message ?? messages.password;
    }
    return null;
  };

  static Validator confirmPassword(
    TextEditingController original, {
    String? message,
  }) => (value) {
    if (value == null || value.isEmpty) return messages.required;
    return value == original.text
        ? null
        : (message ?? messages.passwordMismatch);
  };

  static Validator name({int min = 2, int max = 50, String? message}) =>
      (value) {
        final text = value?.trim() ?? '';
        if (text.isEmpty) return message ?? messages.required;
        if (text.length < min || text.length > max) {
          return message ?? messages.name;
        }
        return _name.hasMatch(text) ? null : (message ?? messages.name);
      };

  static Validator phone({int min = 7, int max = 15, String? message}) =>
      (value) {
        final digits = (value ?? '').replaceAll(RegExp(r'[\s\-().]'), '');
        if (digits.isEmpty) return message ?? messages.required;
        if (!_phone.hasMatch(digits)) return message ?? messages.phone;
        final bare = digits.startsWith('+') ? digits.substring(1) : digits;
        return (bare.length < min || bare.length > max)
            ? (message ?? messages.phone)
            : null;
      };

  static Validator url({bool requireHttps = false, String? message}) =>
      (value) {
        final text = value?.trim() ?? '';
        if (text.isEmpty) return message ?? messages.required;
        final uri = Uri.tryParse(text);
        if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
          return message ?? messages.url;
        }
        if (requireHttps && uri.scheme != 'https') {
          return message ?? messages.url;
        }
        return const {'http', 'https'}.contains(uri.scheme)
            ? null
            : (message ?? messages.url);
      };

  static Validator numeric({String? message}) => (value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return message ?? messages.required;
    return double.tryParse(text) == null ? (message ?? messages.numeric) : null;
  };

  static Validator integerInRange({int? min, int? max, String? message}) =>
      (value) {
        final text = value?.trim() ?? '';
        if (text.isEmpty) return message ?? messages.required;
        final parsed = int.tryParse(text);
        if (parsed == null) return message ?? messages.integer;
        if (min != null && parsed < min) return message ?? messages.integer;
        if (max != null && parsed > max) return message ?? messages.integer;
        return null;
      };

  static Validator otp({int length = 6, String? message}) => (value) {
    final text = value?.trim() ?? '';
    return RegExp('^\\d{$length}\$').hasMatch(text)
        ? null
        : (message ?? messages.otp(length));
  };

  static final RegExp _email = RegExp(
    r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?'
    r'(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$',
  );

  static final RegExp _name = RegExp(r"^[\p{L}\p{M} '\-]+$", unicode: true);

  static final RegExp _phone = RegExp(r'^\+?\d+$');
}
