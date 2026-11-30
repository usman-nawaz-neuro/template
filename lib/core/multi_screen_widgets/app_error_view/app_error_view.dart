import 'package:flutter/material.dart';

import 'package:template/core/error/failure.dart';
import 'package:template/core/multi_screen_widgets/app_primary_button/app_primary_button.dart';
import 'package:template/core/theme/theme_x.dart';

/// Takes the [Failure], not a string: `failure.isRetryable` decides whether
/// a Retry button appears.
class AppErrorView extends StatelessWidget {
  final Failure failure;
  final VoidCallback? onRetry;
  final IconData? icon;

  const AppErrorView({
    super.key,
    required this.failure,
    this.onRetry,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(dimens.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon ?? _iconFor(failure),
              size: dimens.xxl,
              color: context.colors.iconSecondary,
            ),
            SizedBox(height: dimens.md),
            Text(
              failure.message,
              style: context.text.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null && failure.isRetryable) ...[
              SizedBox(height: dimens.lg),
              AppPrimaryButton(
                label: 'Try again',
                onPressed: onRetry,
                variant: AppButtonVariant.secondary,
                expand: false,
                icon: Icons.refresh,
              ),
            ],
          ],
        ),
      ),
    );
  }

  static IconData _iconFor(Failure failure) => switch (failure) {
    NoConnectionFailure() => Icons.wifi_off_outlined,
    TimeoutFailure() || NetworkFailure() => Icons.cloud_off_outlined,
    NotFoundFailure() => Icons.search_off_outlined,
    ForbiddenFailure() || AuthFailure() => Icons.lock_outline,
    RateLimitFailure() => Icons.hourglass_empty_outlined,
    _ => Icons.report_problem_outlined,
  };
}
