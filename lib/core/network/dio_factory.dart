import 'package:dio/dio.dart';

import 'package:template/core/network/connectivity_probe.dart';
import 'package:template/core/network/interceptors/cancel_interceptor.dart';
import 'package:template/core/network/interceptors/connectivity_interceptor.dart';
import 'package:template/core/network/interceptors/log_interceptor.dart';
import 'package:template/core/network/interceptors/retry_interceptor.dart';
import 'package:template/core/network/network_profile.dart';
import 'package:template/core/network/request_cancel_manager.dart';

/// `validateStatus` stays at Dio's default (2xx only) so every error reaches
/// ErrorMapper. Interceptor order: connectivity, cancel, auth (inserted by
/// core_module), retry, log.
Dio createDio({
  required String baseUrl,
  NetworkProfile profile = NetworkProfile.standard,
  ConnectivityProbe? connectivity,
  RequestCancellationManager? cancelManager,
  Map<String, dynamic> headers = const {},
  bool enableRetry = true,
  bool enableLogging = true,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: profile.connectTimeout,
      receiveTimeout: profile.receiveTimeout,
      sendTimeout: profile.sendTimeout,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        ...headers,
      },
      responseType: ResponseType.json,
    ),
  );

  dio.interceptors.addAll([
    if (connectivity != null) ConnectivityInterceptor(connectivity),
    if (cancelManager != null) CancelInterceptor(cancelManager),
    if (enableRetry) RetryInterceptor(dio),
    if (enableLogging) const AppLogInterceptor(),
  ]);

  return dio;
}
