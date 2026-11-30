import 'dart:async';
import 'dart:math';

import 'package:dio/dio.dart';

import 'package:template/core/error/error_mapper.dart';
import 'package:template/core/network/request_body.dart';
import 'package:template/core/network/request_options_keys.dart';

/// Exponential backoff with jitter for timeouts, connection errors and
/// 429/502/503/504. POST/PATCH are retried only with `RequestKeys.idempotent`.
class RetryInterceptor extends Interceptor {
  final Dio _dio;
  final int maxAttempts;
  final Duration baseDelay;
  final Duration maxDelay;

  RetryInterceptor(
    this._dio, {
    this.maxAttempts = 3,
    this.baseDelay = const Duration(milliseconds: 400),
    this.maxDelay = const Duration(seconds: 8),
  });

  static final Random _random = Random();

  // 500 is left out: it is usually a deterministic server bug.
  static const Set<int> retryableStatuses = {429, 502, 503, 504};

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;

    if (!_isRetryable(err) ||
        _isCancelled(options) ||
        !_isSafeToRepeat(options)) {
      return handler.next(err);
    }

    final attempt = (options.extra[RequestKeys.retryAttempt] as int? ?? 0) + 1;
    if (attempt >= maxAttempts) return handler.next(err);

    await Future<void>.delayed(_delayFor(err, attempt));
    if (_isCancelled(options)) return handler.next(err);

    try {
      final response = await _dio.fetch<dynamic>(
        options.copyWith(
          data: await rebuildRequestBody(options),
          extra: {...options.extra, RequestKeys.retryAttempt: attempt},
        ),
      );
      return handler.resolve(response);
    } on DioException catch (retryError) {
      return handler.next(retryError);
    } catch (retryError, stackTrace) {
      return handler.next(
        DioException(
          requestOptions: options,
          error: ErrorMapper.from(retryError, stackTrace),
        ),
      );
    }
  }

  bool _isRetryable(DioException err) => switch (err.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.connectionError => true,
    DioExceptionType.badResponse => retryableStatuses.contains(
      err.response?.statusCode,
    ),
    _ => false,
  };

  bool _isCancelled(RequestOptions options) =>
      options.cancelToken?.isCancelled ?? false;

  bool _isSafeToRepeat(RequestOptions options) {
    if (options.extra[RequestKeys.idempotent] == true) return true;
    const safe = {'GET', 'HEAD', 'OPTIONS', 'PUT', 'DELETE'};
    return safe.contains(options.method.toUpperCase());
  }

  Duration _delayFor(DioException err, int attempt) {
    final retryAfter = ErrorMapper.retryAfterOf(err.response);
    if (retryAfter != null) {
      return retryAfter > maxDelay ? maxDelay : retryAfter;
    }
    final capped = min(
      baseDelay.inMilliseconds * pow(2, attempt - 1).toDouble(),
      maxDelay.inMilliseconds.toDouble(),
    );
    return Duration(
      milliseconds: (capped / 2 + _random.nextDouble() * capped / 2).round(),
    );
  }
}
