import 'package:get_it/get_it.dart';

import 'package:template/core/di/modules/auth_module/auth_module.dart';
import 'package:template/core/di/modules/core_module/core_module.dart';
import 'package:template/core/di/modules/posts_module/posts_module.dart';
import 'package:template/core/di/modules/splash_module/splash_module.dart';

final GetIt sl = GetIt.instance;

Future<void> setupLocator() async {
  // Auth first: it sets the interceptor hook core_module reads when building Dio.
  registerAuthModule();
  registerCoreModule();

  registerSplashModule();
  registerPostsModule();
}
