part of 'posts_bloc.dart';

sealed class PostsEvent extends Equatable {
  const PostsEvent();

  @override
  List<Object?> get props => const [];
}

/// Dispatched from `initState`; also resets the singleton bloc.
final class PostsStarted extends PostsEvent {
  const PostsStarted();
}

final class PostsRefreshed extends PostsEvent {
  const PostsRefreshed();
}
