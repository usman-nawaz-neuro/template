import 'package:template/core/di/service_locator.dart';
import 'package:template/features/splash/presentation/bloc/splash_bloc.dart';

void registerSplashModule() {
  sl.registerLazySingleton<SplashBloc>(
    () => SplashBloc(),
    dispose: (bloc) => bloc.close(),
  );
}
