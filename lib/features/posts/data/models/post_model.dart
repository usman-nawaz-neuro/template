import 'package:template/core/utils/json.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';

class PostModel {
  final int id;
  final String title;
  final String body;

  const PostModel({required this.id, required this.title, required this.body});

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    id: Json.integer(json['id']),
    title: Json.str(json['title']),
    body: Json.str(json['body']),
  );

  PostEntity toEntity() => PostEntity(id: id, title: title, body: body);
}
