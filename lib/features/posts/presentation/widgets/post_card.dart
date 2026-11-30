import 'package:flutter/material.dart';

import 'package:template/core/theme/theme_x.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';

class PostCard extends StatelessWidget {
  final PostEntity post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(dimens.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(post.title, style: context.text.titleMedium),
            SizedBox(height: dimens.xs),
            Text(
              post.body,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
