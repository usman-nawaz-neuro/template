import 'package:dio/dio.dart';

import 'package:template/core/config/app_config.dart';
import 'package:template/core/di/service_locator.dart';
import 'package:template/core/network/connectivity_probe.dart';
import 'package:template/core/network/connectivity_service.dart';
import 'package:template/core/network/dio_factory.dart';
import 'package:template/core/network/interceptors/retry_interceptor.dart';
import 'package:template/core/network/network_profile.dart';
import 'package:template/core/network/request_cancel_manager.dart';

typedef AuthInterceptorFactory = Interceptor Function(Dio dio);

/// Set by `registerAuthModule()`; stays null in an app without auth.
AuthInterceptorFactory? authInterceptorFactory;

void registerCoreModule() {
  sl.registerLazySingleton<ConnectivityProbe>(() => ConnectivityService());
  sl.registerLazySingleton<RequestCancellationManager>(
    () => RequestCancellationManager(),
  );

  // One Dio per profile and one auth interceptor each, so token refresh stays
  // single-flight.
  for (final profile in NetworkProfile.values) {
    sl.registerLazySingleton<Dio>(() {
      final dio = createDio(
        baseUrl: AppConfig.baseUrl,
        profile: profile,
        connectivity: sl<ConnectivityProbe>(),
        cancelManager: sl<RequestCancellationManager>(),
      );
      final factory = authInterceptorFactory;
      if (factory != null) {
        final retryIndex = dio.interceptors.indexWhere(
          (interceptor) => interceptor is RetryInterceptor,
        );
        dio.interceptors.insert(
          retryIndex == -1 ? dio.interceptors.length : retryIndex,
          factory(dio),
        );
      }
      return dio;
    }, instanceName: profile.instanceName);
  }
}

Dio get standardClient => sl<Dio>();

Dio get longRunningClient =>
    sl<Dio>(instanceName: NetworkProfile.longRunning.name);
