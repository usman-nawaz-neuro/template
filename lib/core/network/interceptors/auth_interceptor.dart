import 'dart:async';

import 'package:dio/dio.dart';

import 'package:template/core/network/request_body.dart';
import 'package:template/core/network/request_options_keys.dart';
import 'package:template/core/network/session_refresher.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';

/// Attaches the bearer token and, on a 401, refreshes once and replays the
/// request once. It never navigates; a dead session is emitted on AuthEventBus.
class AuthInterceptor extends Interceptor {
  final Dio _dio;
  final TokenStore _tokenStore;
  final SessionRefresher _refresher;

  AuthInterceptor(this._dio, this._tokenStore, this._refresher);

  static const _replayedKey = '_authReplayed';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final accessToken = _tokenStore.current?.accessToken;
    if (!_skips(options) && accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        _skips(options) ||
        options.extra[_replayedKey] == true) {
      return handler.next(err);
    }

    if (!await _refresher.refresh()) return handler.next(err);
    if (options.cancelToken?.isCancelled ?? false) return handler.next(err);

    try {
      final response = await _dio.fetch<dynamic>(
        options.copyWith(
          data: await rebuildRequestBody(options),
          extra: {...options.extra, _replayedKey: true},
        ),
      );
      return handler.resolve(response);
    } on DioException catch (replayError) {
      return handler.next(replayError);
    }
  }

  bool _skips(RequestOptions options) =>
      options.extra[RequestKeys.skipAuth] == true;
}
