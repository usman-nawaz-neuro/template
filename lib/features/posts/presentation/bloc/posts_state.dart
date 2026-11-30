part of 'posts_bloc.dart';

enum PostsStatus { initial, loading, success, failure }

enum PostsView { loading, error, empty, list }

@immutable
class PostsState extends Equatable {
  final PostsStatus status;
  final List<PostEntity> posts;
  final Failure? failure;

  const PostsState({
    this.status = PostsStatus.initial,
    this.posts = const [],
    this.failure,
  });

  PostsView get view {
    if (posts.isNotEmpty) return PostsView.list;
    return switch (status) {
      PostsStatus.initial || PostsStatus.loading => PostsView.loading,
      PostsStatus.failure => PostsView.error,
      PostsStatus.success => PostsView.empty,
    };
  }

  /// A refresh failed while a list was already showing.
  bool get hasStaleFailure => status == PostsStatus.failure && posts.isNotEmpty;

  // Values carry forward; the failure verdict is cleared unless passed.
  PostsState copyWith({
    PostsStatus? status,
    List<PostEntity>? posts,
    Failure? failure,
  }) => PostsState(
    status: status ?? this.status,
    posts: posts ?? this.posts,
    failure: failure,
  );

  @override
  List<Object?> get props => [status, posts, failure];
}
