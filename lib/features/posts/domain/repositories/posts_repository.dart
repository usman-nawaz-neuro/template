import 'package:template/core/error/result.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';

abstract interface class PostsRepository {
  Future<Result<List<PostEntity>>> getPosts();
}
