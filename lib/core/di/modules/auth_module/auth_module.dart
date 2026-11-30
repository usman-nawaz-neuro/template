import 'package:template/core/config/app_config.dart';
import 'package:template/core/di/modules/core_module/core_module.dart';
import 'package:template/core/di/service_locator.dart';
import 'package:template/core/network/dio_factory.dart';
import 'package:template/core/network/interceptors/auth_interceptor.dart';
import 'package:template/core/network/request_cancel_manager.dart';
import 'package:template/core/network/session_refresher.dart';
import 'package:template/features/auth/session/data/auth_event_bus.dart';
import 'package:template/features/auth/session/data/local/secure_token_store.dart';
import 'package:template/features/auth/session/data/repositories/session_repository_impl.dart';
import 'package:template/features/auth/session/domain/repositories/session_repository.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';
import 'package:template/features/auth/session/domain/usecases/restore_session_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/save_session_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/sign_out_usecase.dart';

void registerAuthModule() {
  sl.registerLazySingleton<AuthEventBus>(() => AuthEventBus());
  sl.registerLazySingleton<TokenStore>(() => SecureTokenStore());
  sl.registerLazySingleton<SessionRepository>(
    () => SessionRepositoryImpl(
      createDio(baseUrl: AppConfig.baseUrl, enableRetry: false),
    ),
  );

  sl.registerLazySingleton<RestoreSessionUseCase>(
    () => RestoreSessionUseCase(sl()),
  );
  sl.registerLazySingleton<SaveSessionUseCase>(() => SaveSessionUseCase(sl()));
  sl.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(sl(), sl<RequestCancellationManager>()),
  );

  sl.registerLazySingleton<SessionRefresher>(
    () => SessionRefresher(sl(), sl(), sl<AuthEventBus>()),
  );

  authInterceptorFactory = (dio) =>
      AuthInterceptor(dio, sl<TokenStore>(), sl<SessionRefresher>());
}
