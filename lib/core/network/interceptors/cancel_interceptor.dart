import 'package:dio/dio.dart';

import 'package:template/core/network/cancel_tag.dart';
import 'package:template/core/network/request_cancel_manager.dart';
import 'package:template/core/network/request_options_keys.dart';

class CancelInterceptor extends Interceptor {
  final RequestCancellationManager _manager;

  CancelInterceptor(this._manager);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final tag = options.extra[RequestKeys.cancelTag];
    if (tag is CancelTag && options.cancelToken == null) {
      options.cancelToken = _manager.tokenFor(tag);
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _manager.prune();
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _manager.prune();
    handler.next(err);
  }
}
