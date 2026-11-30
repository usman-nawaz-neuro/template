import 'package:flutter/material.dart';

/// Navigation for code without a BuildContext (auth events, notification
/// taps). Prefer `Navigator.of(context)` when a context exists.
abstract final class AppNavigator {
  const AppNavigator._();

  static final GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();

  static NavigatorState? get _nav => key.currentState;

  static BuildContext? get context => key.currentContext;

  static Future<T?>? push<T>(String routeName, {Object? arguments}) =>
      _nav?.pushNamed<T>(routeName, arguments: arguments);

  static Future<T?>? replace<T>(String routeName, {Object? arguments}) =>
      _nav?.pushReplacementNamed<T, void>(routeName, arguments: arguments);

  static Future<T?>? resetTo<T>(String routeName, {Object? arguments}) =>
      _nav?.pushNamedAndRemoveUntil<T>(
        routeName,
        (route) => false,
        arguments: arguments,
      );

  static void pop<T>([T? result]) {
    final nav = _nav;
    if (nav != null && nav.canPop()) nav.pop<T>(result);
  }
}
