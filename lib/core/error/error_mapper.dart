import 'dart:io';

import 'package:dio/dio.dart';

import 'package:template/core/error/error_messages.dart';
import 'package:template/core/error/failure.dart';

/// The one place an exception becomes a [Failure]. Works because Dio's
/// `validateStatus` stays at its default, so every non-2xx arrives here.
abstract final class ErrorMapper {
  const ErrorMapper._();

  static ErrorMessages messages = const ErrorMessages();

  static Failure from(Object error, [StackTrace? stackTrace]) {
    if (error is Failure) return error;
    if (error is DioException) return _fromDio(error, stackTrace);
    if (error is SocketException) {
      return NetworkFailure(cause: error, stackTrace: stackTrace);
    }
    if (error is FormatException) {
      return ServerFailure(
        message: messages.fallback,
        code: 'malformed_response',
        cause: error,
        stackTrace: stackTrace,
      );
    }
    return UnknownFailure(
      message: messages.fallback,
      cause: error,
      stackTrace: stackTrace,
    );
  }

  static Failure _fromDio(DioException e, StackTrace? stackTrace) {
    final s = stackTrace ?? e.stackTrace;

    final attached = e.error;
    if (attached is Failure) return attached;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return TimeoutFailure(
          message: messages.timeout,
          cause: e,
          stackTrace: s,
        );

      case DioExceptionType.cancel:
        return CancelledFailure(
          message: messages.cancelled,
          cause: e,
          stackTrace: s,
        );

      case DioExceptionType.connectionError:
        final offline = e.error is SocketException || e.error is HttpException;
        return offline
            ? NoConnectionFailure(
                message: messages.noConnection,
                cause: e,
                stackTrace: s,
              )
            : NetworkFailure(
                message: messages.unstableNetwork,
                cause: e,
                stackTrace: s,
              );

      case DioExceptionType.badCertificate:
        return NetworkFailure(
          message: messages.badCertificate,
          cause: e,
          stackTrace: s,
        );

      case DioExceptionType.badResponse:
        return _fromResponse(e, s);

      case DioExceptionType.unknown:
        if (e.error is SocketException) {
          return NoConnectionFailure(
            message: messages.noConnection,
            cause: e,
            stackTrace: s,
          );
        }
        return UnknownFailure(
          message: messages.fallback,
          cause: e,
          stackTrace: s,
        );
    }
  }

  static Failure _fromResponse(DioException e, StackTrace? s) {
    final response = e.response;
    final status = response?.statusCode;
    final body = response?.data;
    final serverMessage = extractMessage(body);
    final code = extractCode(body);

    switch (status) {
      case 400:
      case 409:
      case 422:
        return ValidationFailure(
          message: serverMessage ?? messages.validation,
          fieldErrors: extractFieldErrors(body),
          statusCode: status,
          code: code,
          cause: e,
          stackTrace: s,
        );
      case 401:
        return AuthFailure(
          message: serverMessage ?? messages.unauthorized,
          code: code,
          cause: e,
          stackTrace: s,
        );
      case 402:
        return PaymentRequiredFailure(
          message: serverMessage ?? messages.paymentRequired,
          code: code,
          cause: e,
          stackTrace: s,
        );
      case 403:
        return ForbiddenFailure(
          message: serverMessage ?? messages.forbidden,
          code: code,
          cause: e,
          stackTrace: s,
        );
      case 404:
        return NotFoundFailure(
          message: serverMessage ?? messages.notFound,
          code: code,
          cause: e,
          stackTrace: s,
        );
      case 429:
        return RateLimitFailure(
          message: serverMessage ?? messages.rateLimited,
          retryAfter: retryAfterOf(response),
          code: code,
          cause: e,
          stackTrace: s,
        );
      default:
        return ServerFailure(
          message:
              serverMessage ??
              ((status ?? 0) >= 500 ? messages.server : messages.fallback),
          statusCode: status,
          code: code,
          cause: e,
          stackTrace: s,
        );
    }
  }

  // Accepted body shapes: plain string, {"detail": ...} (string, map or
  // FastAPI list), {"message"|"error": ...}, {"errors": {field: [..]}}, and
  // Django REST's flat {field: [..]}.
  static String? extractMessage(dynamic body) {
    if (body == null) return null;

    if (body is String) {
      final trimmed = body.trim();
      if (trimmed.isEmpty || _looksLikeHtml(trimmed)) return null;
      return trimmed;
    }

    if (body is List) return _firstListMessage(body) ?? _firstStringDeep(body);

    if (body is! Map) return null;

    final detail = body['detail'];
    if (detail is String && detail.trim().isNotEmpty) return detail.trim();
    if (detail is Map) {
      final nested = _nonEmpty(detail['message']) ?? _nonEmpty(detail['msg']);
      if (nested != null) return nested;
    }
    if (detail is List) {
      final fromList = _firstListMessage(detail);
      if (fromList != null) return fromList;
    }

    final nonField = body['non_field_errors'];
    if (nonField is List) {
      final fromNonField = _firstStringDeep(nonField);
      if (fromNonField != null) return fromNonField;
    }

    return _scalar(body['message']) ??
        _scalar(body['error']) ??
        _scalar(body['error_description']) ??
        _firstStringDeep(body['errors']) ??
        _drfFieldErrors(body).values.firstOrNull?.firstOrNull ??
        _firstStringDeep(body);
  }

  static String? extractCode(dynamic body) {
    if (body is! Map) return null;
    final detail = body['detail'];
    if (detail is Map) {
      final nested = _scalar(detail['code']) ?? _scalar(detail['error_code']);
      if (nested != null) return nested;
    }
    return _scalar(body['code']) ?? _scalar(body['error_code']);
  }

  static Map<String, List<String>> extractFieldErrors(dynamic body) {
    final result = <String, List<String>>{};
    if (body is! Map) return result;

    final detail = body['detail'];
    if (detail is List) {
      for (final entry in detail) {
        if (entry is! Map) continue;
        final loc = entry['loc'];
        final msg = _nonEmpty(entry['msg']) ?? _nonEmpty(entry['message']);
        if (msg == null) continue;
        final field = (loc is List && loc.isNotEmpty)
            ? loc.last.toString()
            : '_';
        result.putIfAbsent(field, () => <String>[]).add(msg);
      }
    }

    final errors = body['errors'];
    if (errors is Map) {
      errors.forEach((key, value) {
        final msgs = _allStringsDeep(value);
        if (msgs.isNotEmpty) {
          result.putIfAbsent(key.toString(), () => <String>[]).addAll(msgs);
        }
      });
    }

    _drfFieldErrors(body).forEach((field, msgs) {
      result.putIfAbsent(field, () => <String>[]).addAll(msgs);
    });

    return result;
  }

  static Duration? retryAfterOf(Response<dynamic>? response) {
    final raw = response?.headers.value('retry-after');
    if (raw == null) return null;
    final seconds = int.tryParse(raw.trim());
    if (seconds != null) return Duration(seconds: seconds);
    final date = DateTime.tryParse(raw.trim());
    if (date == null) return null;
    final delta = date.difference(DateTime.now());
    return delta.isNegative ? Duration.zero : delta;
  }

  static const _envelopeKeys = <String>{
    'detail',
    'errors',
    'success',
    'message',
    'error',
    'error_description',
    'non_field_errors',
    'code',
    'error_code',
    'status',
  };

  static Map<String, List<String>> _drfFieldErrors(Map<dynamic, dynamic> body) {
    final result = <String, List<String>>{};
    body.forEach((key, value) {
      final field = key.toString();
      if (_envelopeKeys.contains(field)) return;
      if (value is List || value is Map) {
        final msgs = _allStringsDeep(value);
        if (msgs.isNotEmpty) result[field] = msgs;
      }
    });
    return result;
  }

  static bool _looksLikeHtml(String trimmed) {
    final start = trimmed.toLowerCase();
    return start.startsWith('<!doctype html') || start.startsWith('<html');
  }

  static String? _nonEmpty(dynamic value) {
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }

  static String? _scalar(dynamic value) =>
      value is String || value is num ? _nonEmpty(value) : null;

  static String? _firstStringDeep(dynamic value, [int depth = 0]) {
    if (depth > 5) return null;
    if (value is String) return _nonEmpty(value);
    final children = value is List
        ? value
        : value is Map
        ? value.values
        : const [];
    for (final item in children) {
      final found = _firstStringDeep(item, depth + 1);
      if (found != null) return found;
    }
    return null;
  }

  static List<String> _allStringsDeep(dynamic value, [int depth = 0]) {
    if (depth > 5) return const [];
    if (value is String) {
      final text = _nonEmpty(value);
      return text == null ? const [] : [text];
    }
    if (value is List) {
      return [for (final item in value) ..._allStringsDeep(item, depth + 1)];
    }
    if (value is Map) {
      return [
        for (final item in value.values) ..._allStringsDeep(item, depth + 1),
      ];
    }
    return const [];
  }

  static String? _firstListMessage(List<dynamic> list) {
    for (final entry in list) {
      final msg = entry is Map
          ? _nonEmpty(entry['msg']) ?? _nonEmpty(entry['message'])
          : _nonEmpty(entry);
      if (msg != null) return msg;
    }
    return null;
  }
}
