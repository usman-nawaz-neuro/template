import 'package:dio/dio.dart';

import 'package:template/core/error/error_mapper.dart';
import 'package:template/core/error/failure.dart';
import 'package:template/core/network/connectivity_probe.dart';
import 'package:template/core/network/request_options_keys.dart';

class ConnectivityInterceptor extends Interceptor {
  final ConnectivityProbe _probe;

  ConnectivityInterceptor(this._probe);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[RequestKeys.skipConnectivityCheck] == true ||
        await _probe.isConnected) {
      return handler.next(options);
    }

    handler.reject(
      DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        error: NoConnectionFailure(message: ErrorMapper.messages.noConnection),
        message: ErrorMapper.messages.noConnection,
      ),
    );
  }
}
