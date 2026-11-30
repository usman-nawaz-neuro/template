import 'package:flutter/material.dart';

import 'package:template/core/multi_screen_widgets/app_primary_button/app_primary_button.dart';
import 'package:template/core/theme/theme_x.dart';

class AppEmptyState extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  const AppEmptyState({
    super.key,
    required this.title,
    this.subtitle,
    this.icon = Icons.inbox_outlined,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;
    final subtitle = this.subtitle;
    final actionLabel = this.actionLabel;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(dimens.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: dimens.xxl, color: context.colors.iconSecondary),
            SizedBox(height: dimens.md),
            Text(
              title,
              style: context.text.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              SizedBox(height: dimens.xs),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: dimens.lg),
              AppPrimaryButton(
                label: actionLabel,
                onPressed: onAction,
                expand: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
