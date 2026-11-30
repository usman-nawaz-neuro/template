import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:template/core/config/app_config.dart';
import 'package:template/core/di/service_locator.dart';
import 'package:template/core/multi_screen_widgets/offline_banner/offline_banner.dart';
import 'package:template/core/routes/app_navigator.dart';
import 'package:template/core/routes/app_routes.dart';
import 'package:template/core/routes/routes_name.dart';
import 'package:template/core/theme/app_theme.dart';
import 'package:template/features/auth/session/presentation/session_expiry_listener.dart';
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:template/features/splash/presentation/bloc/splash_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) => MultiBlocProvider(
        // `.value`, never `create:`: get_it owns these singletons, and `create:`
        // would close them when the provider is disposed.
        providers: [
          BlocProvider<SplashBloc>.value(value: sl<SplashBloc>()),
          BlocProvider<PostsBloc>.value(value: sl<PostsBloc>()),
        ],
        child: SessionExpiryListener(
          child: ValueListenableBuilder<ThemeMode>(
            valueListenable: AppTheme.mode,
            builder: (context, mode, _) => MaterialApp(
              title: AppConfig.appName,
              debugShowCheckedModeBanner: false,
              navigatorKey: AppNavigator.key,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: mode,
              initialRoute: RoutesName.splash,
              onGenerateRoute: AppRoutes.onGenerateRoute,
              builder: (context, child) =>
                  OfflineBanner(child: child ?? const SizedBox.shrink()),
            ),
          ),
        ),
      ),
    );
  }
}
