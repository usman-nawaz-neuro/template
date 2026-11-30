// Real and dummy imports both stay, so the swap is a two-comment edit.
// ignore_for_file: unused_import

import 'package:template/core/di/modules/core_module/core_module.dart';
import 'package:template/core/di/service_locator.dart';
import 'package:template/features/posts/data/dummy/posts_dummy_repository_impl.dart';
import 'package:template/features/posts/data/repositories/posts_repository_impl.dart';
import 'package:template/features/posts/domain/repositories/posts_repository.dart';
import 'package:template/features/posts/domain/usecases/get_posts_usecase.dart';
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart';

void registerPostsModule() {
  // --- REAL API ---
  sl.registerLazySingleton<PostsRepository>(
    () => PostsRepositoryImpl(standardClient),
  );

  // --- DUMMY API (uncomment this, comment the REAL block above) ---
  // sl.registerLazySingleton<PostsRepository>(() => PostsDummyRepositoryImpl());

  sl.registerLazySingleton<GetPostsUseCase>(() => GetPostsUseCase(sl()));

  sl.registerLazySingleton<PostsBloc>(
    () => PostsBloc(sl()),
    dispose: (bloc) => bloc.close(),
  );
}
