import 'package:template/core/error/result.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'package:template/features/posts/domain/repositories/posts_repository.dart';

class PostsDummyRepositoryImpl implements PostsRepository {
  static const _latency = Duration(milliseconds: 500);

  @override
  Future<Result<List<PostEntity>>> getPosts() async {
    await Future<void>.delayed(_latency);
    return const Success([
      PostEntity(
        id: 1,
        title: 'Welcome',
        body: 'This list comes from the dummy repository.',
      ),
      PostEntity(
        id: 2,
        title: 'Swap to real',
        body: 'Toggle the blocks in posts_module.dart.',
      ),
    ]);
  }
}
