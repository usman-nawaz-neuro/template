import 'package:flutter/material.dart';

import 'package:template/core/multi_screen_widgets/app_empty_state/app_empty_state.dart';
import 'package:template/core/multi_screen_widgets/app_scaffold/app_scaffold.dart';
import 'package:template/core/routes/routes_name.dart';
import 'package:template/features/posts/presentation/screen/posts_screen.dart';
import 'package:template/features/showcase/presentation/screen/widget_showcase_screen.dart';
import 'package:template/features/splash/presentation/screen/splash_screen.dart';

/// Screens with parameters take a typed args class through
/// `settings.arguments`, never a Map.
abstract final class AppRoutes {
  const AppRoutes._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.splash:
        return _page(const SplashScreen(), settings);
      case RoutesName.home:
        return _page(const PostsScreen(), settings);
      case RoutesName.widgetShowcase:
        return _page(const WidgetShowcaseScreen(), settings);
      default:
        return _page(const _UnknownRouteScreen(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _page(
    Widget screen,
    RouteSettings settings,
  ) => MaterialPageRoute<dynamic>(builder: (_) => screen, settings: settings);
}

class _UnknownRouteScreen extends StatelessWidget {
  const _UnknownRouteScreen();

  @override
  Widget build(BuildContext context) => const AppScaffold(
    title: 'Not found',
    body: AppEmptyState(
      icon: Icons.explore_off_outlined,
      title: 'This page does not exist.',
    ),
  );
}
