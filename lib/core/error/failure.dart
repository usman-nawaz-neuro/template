import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable implements Exception {
  /// Safe to show to the user.
  final String message;
  final int? statusCode;

  /// Machine-readable backend code. Branch on this, never on [message].
  final String? code;
  final Object? cause;
  final StackTrace? stackTrace;

  const Failure({
    required this.message,
    this.statusCode,
    this.code,
    this.cause,
    this.stackTrace,
  });

  bool get isRetryable => false;

  @override
  List<Object?> get props => [runtimeType, message, statusCode, code];

  @override
  String toString() =>
      '$runtimeType(message: $message, statusCode: $statusCode, code: $code)';
}

final class NoConnectionFailure extends Failure {
  const NoConnectionFailure({
    super.message = 'No internet connection. Check your network and try again.',
    super.cause,
    super.stackTrace,
  });

  @override
  bool get isRetryable => true;
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.message = 'The request timed out. Please try again.',
    super.cause,
    super.stackTrace,
  });

  @override
  bool get isRetryable => true;
}

final class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'Network is unstable. Please try again.',
    super.cause,
    super.stackTrace,
  });

  @override
  bool get isRetryable => true;
}

/// The user left the screen. Swallow it; never show a message.
final class CancelledFailure extends Failure {
  const CancelledFailure({
    super.message = 'Request cancelled.',
    super.cause,
    super.stackTrace,
  });
}

final class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.statusCode,
    super.code,
    super.cause,
    super.stackTrace,
  });

  @override
  bool get isRetryable => (statusCode ?? 0) >= 500;
}

final class AuthFailure extends Failure {
  const AuthFailure({
    required super.message,
    super.statusCode = 401,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

final class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    required super.message,
    super.statusCode = 403,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure({
    required super.message,
    super.statusCode = 404,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

/// 400 / 409 / 422. [fieldErrors] is keyed by form field name.
final class ValidationFailure extends Failure {
  final Map<String, List<String>> fieldErrors;

  const ValidationFailure({
    required super.message,
    this.fieldErrors = const {},
    super.statusCode,
    super.code,
    super.cause,
    super.stackTrace,
  });

  String? errorFor(String field) => fieldErrors[field]?.firstOrNull;

  @override
  List<Object?> get props => [...super.props, fieldErrors];
}

final class PaymentRequiredFailure extends Failure {
  const PaymentRequiredFailure({
    required super.message,
    super.statusCode = 402,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

final class RateLimitFailure extends Failure {
  final Duration? retryAfter;

  const RateLimitFailure({
    required super.message,
    this.retryAfter,
    super.statusCode = 429,
    super.code,
    super.cause,
    super.stackTrace,
  });

  @override
  bool get isRetryable => true;

  @override
  List<Object?> get props => [...super.props, retryAfter];
}

final class CacheFailure extends Failure {
  const CacheFailure({
    required super.message,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

final class UnknownFailure extends Failure {
  const UnknownFailure({
    required super.message,
    super.statusCode,
    super.code,
    super.cause,
    super.stackTrace,
  });
}
