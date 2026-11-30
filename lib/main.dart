import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:template/app.dart';
import 'package:template/core/config/app_config.dart';
import 'package:template/core/di/service_locator.dart';
import 'package:template/core/theme/app_theme.dart';
import 'package:template/core/utils/app_logger.dart';
import 'package:template/features/auth/session/domain/usecases/restore_session_usecase.dart';

// Order matters: config before DI (clients read BASE_URL), theme before the
// first frame (no light flash), session before the first request.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  try {
    await AppConfig.load();
  } on MissingConfigException catch (error) {
    AppLogger.e('Configuration invalid', error);
    runApp(_ConfigErrorApp(message: error.toString()));
    return;
  }

  if (AppConfig.verboseLogging) AppLogger.minLevel = LogLevel.verbose;

  await AppTheme.restore();
  await setupLocator();
  await sl<RestoreSessionUseCase>()();

  runApp(const App());
}

class _ConfigErrorApp extends StatelessWidget {
  final String message;

  const _ConfigErrorApp({required this.message});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(child: Text(message, textAlign: TextAlign.center)),
      ),
    );
  }
}
