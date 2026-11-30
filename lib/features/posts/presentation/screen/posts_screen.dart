import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:template/core/multi_screen_widgets/app_empty_state/app_empty_state.dart';
import 'package:template/core/multi_screen_widgets/app_error_view/app_error_view.dart';
import 'package:template/core/multi_screen_widgets/app_loader/app_loader.dart';
import 'package:template/core/multi_screen_widgets/app_scaffold/app_scaffold.dart';
import 'package:template/core/multi_screen_widgets/app_snack_bar/app_snack_bar.dart';
import 'package:template/core/routes/routes_name.dart';
import 'package:template/core/theme/theme_x.dart';
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:template/features/posts/presentation/widgets/post_card.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PostsBloc>().add(const PostsStarted());
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Posts',
      padded: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.widgets_outlined),
          onPressed: () =>
              Navigator.pushNamed(context, RoutesName.widgetShowcase),
        ),
      ],
      body: BlocListener<PostsBloc, PostsState>(
        listenWhen: (p, c) => !p.hasStaleFailure && c.hasStaleFailure,
        listener: (context, state) => showAppSnackBar(
          context,
          message: state.failure?.message ?? '',
          type: AppSnackBarType.error,
        ),
        child: const _PostsBody(),
      ),
    );
  }
}

class _PostsBody extends StatelessWidget {
  const _PostsBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostsBloc, PostsState>(
      buildWhen: (p, c) => p.view != c.view || p.posts != c.posts,
      builder: (context, state) {
        final failure = state.failure;
        return switch (state.view) {
          PostsView.loading => const AppLoader(),
          PostsView.error when failure != null => AppErrorView(
            failure: failure,
            onRetry: () => context.read<PostsBloc>().add(const PostsStarted()),
          ),
          PostsView.error ||
          PostsView.empty => const AppEmptyState(title: 'No posts yet'),
          PostsView.list => _PostsList(state: state),
        };
      },
    );
  }
}

class _PostsList extends StatelessWidget {
  final PostsState state;

  const _PostsList({required this.state});

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return RefreshIndicator(
      onRefresh: () async {
        final bloc = context.read<PostsBloc>()..add(const PostsRefreshed());
        await bloc.stream.firstWhere((s) => s.status != PostsStatus.loading);
      },
      child: ListView.separated(
        padding: EdgeInsets.all(dimens.screenPadding),
        itemCount: state.posts.length,
        separatorBuilder: (_, _) => SizedBox(height: dimens.sm),
        itemBuilder: (_, index) => PostCard(post: state.posts[index]),
      ),
    );
  }
}
