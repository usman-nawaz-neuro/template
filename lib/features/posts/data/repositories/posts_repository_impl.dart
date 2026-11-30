import 'package:dio/dio.dart';

import 'package:template/core/api/api_endpoints.dart';
import 'package:template/core/error/result.dart';
import 'package:template/core/network/base_repository.dart';
import 'package:template/core/network/cancel_tag.dart';
import 'package:template/core/network/request_options_keys.dart';
import 'package:template/core/utils/json.dart';
import 'package:template/features/posts/data/models/post_model.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'package:template/features/posts/domain/repositories/posts_repository.dart';

class PostsRepositoryImpl with BaseRepository implements PostsRepository {
  final Dio _dio;

  PostsRepositoryImpl(this._dio);

  @override
  Future<Result<List<PostEntity>>> getPosts() => guard(() async {
    final response = await _dio.get<dynamic>(
      ApiEndpoints.posts,
      options: Options(extra: {RequestKeys.cancelTag: CancelTag.posts}),
    );
    return Json.list(
      response.data,
      PostModel.fromJson,
    ).map((model) => model.toEntity()).toList();
  });
}
