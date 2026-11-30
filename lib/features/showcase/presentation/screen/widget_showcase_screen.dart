import 'package:flutter/material.dart';

import 'package:template/core/error/failure.dart';
import 'package:template/core/multi_screen_widgets/app_empty_state/app_empty_state.dart';
import 'package:template/core/multi_screen_widgets/app_error_view/app_error_view.dart';
import 'package:template/core/multi_screen_widgets/app_form_field/app_form_field.dart';
import 'package:template/core/multi_screen_widgets/app_loader/app_loader.dart';
import 'package:template/core/multi_screen_widgets/app_primary_button/app_primary_button.dart';
import 'package:template/core/multi_screen_widgets/app_scaffold/app_scaffold.dart';
import 'package:template/core/multi_screen_widgets/app_snack_bar/app_snack_bar.dart';
import 'package:template/core/theme/app_theme.dart';
import 'package:template/core/theme/theme_x.dart';

/// Every shared widget in core/multi_screen_widgets, rendered once. Register
/// each new shared widget here.
class WidgetShowcaseScreen extends StatelessWidget {
  const WidgetShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return AppScaffold(
      title: 'Widget showcase',
      actions: const [
        IconButton(
          onPressed: AppTheme.toggle,
          icon: Icon(Icons.brightness_6_outlined),
        ),
      ],
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: dimens.lg),
        children: [
          const _Section(
            title: 'AppEmptyState',
            child: AppEmptyState(
              title: 'Nothing here yet',
              subtitle: 'Items you add will show up here.',
            ),
          ),
          const _Section(
            title: 'AppErrorView',
            child: AppErrorView(failure: NoConnectionFailure(), onRetry: _noop),
          ),
          _Section(
            title: 'AppPrimaryButton',
            child: Column(
              children: [
                const AppPrimaryButton(label: 'Primary', onPressed: _noop),
                SizedBox(height: dimens.sm),
                const AppPrimaryButton(
                  label: 'Secondary',
                  onPressed: _noop,
                  variant: AppButtonVariant.secondary,
                ),
                SizedBox(height: dimens.sm),
                const AppPrimaryButton(
                  label: 'Danger',
                  onPressed: _noop,
                  variant: AppButtonVariant.danger,
                ),
                SizedBox(height: dimens.sm),
                const AppPrimaryButton(
                  label: 'Loading',
                  onPressed: _noop,
                  isLoading: true,
                ),
                SizedBox(height: dimens.sm),
                const AppPrimaryButton(label: 'Disabled', onPressed: null),
              ],
            ),
          ),
          _Section(
            title: 'AppFormField',
            child: Column(
              children: [
                const AppFormField(label: 'Email', hint: 'you@example.com'),
                SizedBox(height: dimens.md),
                const AppFormField(label: 'Password', obscure: true),
                SizedBox(height: dimens.md),
                const AppFormField(
                  label: 'With error',
                  errorText: 'This field is required.',
                ),
              ],
            ),
          ),
          const _Section(
            title: 'AppLoader',
            child: AppLoader(message: 'Loading…'),
          ),
          _Section(
            title: 'showAppSnackBar',
            child: AppPrimaryButton(
              label: 'Show snack bar',
              variant: AppButtonVariant.secondary,
              onPressed: () => showAppSnackBar(
                context,
                message: 'Saved',
                type: AppSnackBarType.success,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void _noop() {}
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Padding(
      padding: EdgeInsets.only(bottom: dimens.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.text.titleSmall),
          SizedBox(height: dimens.sm),
          child,
        ],
      ),
    );
  }
}
