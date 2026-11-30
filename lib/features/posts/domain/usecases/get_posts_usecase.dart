import 'package:template/core/error/result.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'package:template/features/posts/domain/repositories/posts_repository.dart';

class GetPostsUseCase {
  final PostsRepository _repository;

  const GetPostsUseCase(this._repository);

  Future<Result<List<PostEntity>>> call() => _repository.getPosts();
}
