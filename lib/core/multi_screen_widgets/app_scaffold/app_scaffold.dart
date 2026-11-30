import 'package:flutter/material.dart';

import 'package:template/core/multi_screen_widgets/app_loader/app_loader.dart';
import 'package:template/core/theme/theme_x.dart';

/// Page shell: safe area, screen padding, tap-outside to close the keyboard,
/// and a loading overlay.
class AppScaffold extends StatelessWidget {
  final String? title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? leading;
  final Widget? bottomBar;
  final Widget? floatingActionButton;
  final bool padded;
  final bool isLoading;
  final String? loadingMessage;
  final bool showAppBar;

  const AppScaffold({
    super.key,
    this.title,
    required this.body,
    this.actions,
    this.leading,
    this.bottomBar,
    this.floatingActionButton,
    this.padded = true,
    this.isLoading = false,
    this.loadingMessage,
    this.showAppBar = true,
  });

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final hasAppBar =
        showAppBar && (title != null || actions != null || leading != null);

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: hasAppBar
            ? AppBar(
                title: title == null ? null : Text(title),
                actions: actions,
                leading: leading,
              )
            : null,
        body: SafeArea(
          child: AppLoadingOverlay(
            isLoading: isLoading,
            message: loadingMessage,
            child: padded
                ? Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.dimens.screenPadding,
                    ),
                    child: body,
                  )
                : body,
          ),
        ),
        bottomNavigationBar: bottomBar,
        floatingActionButton: floatingActionButton,
      ),
    );
  }
}
