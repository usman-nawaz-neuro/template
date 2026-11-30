import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:template/core/error/failure.dart';
import 'package:template/core/error/result.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'package:template/features/posts/domain/usecases/get_posts_usecase.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetPostsUseCase _getPosts;

  PostsBloc(this._getPosts) : super(const PostsState()) {
    on<PostsStarted>(_onStarted);
    on<PostsRefreshed>(_onRefreshed);
  }

  Future<void> _onStarted(PostsStarted event, Emitter<PostsState> emit) async {
    emit(const PostsState(status: PostsStatus.loading));
    await _load(emit);
  }

  Future<void> _onRefreshed(
    PostsRefreshed event,
    Emitter<PostsState> emit,
  ) async {
    emit(state.copyWith(status: PostsStatus.loading));
    await _load(emit);
  }

  Future<void> _load(Emitter<PostsState> emit) async {
    switch (await _getPosts()) {
      case Success(:final data):
        emit(state.copyWith(status: PostsStatus.success, posts: data));
      case Err(:final failure) when failure is CancelledFailure:
        return;
      case Err(:final failure):
        emit(state.copyWith(status: PostsStatus.failure, failure: failure));
    }
  }
}
