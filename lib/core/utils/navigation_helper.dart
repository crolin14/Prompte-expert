import 'package:flutter/material.dart';

/// Helper class for navigation utilities
class NavigationHelper {
  /// Navigate to a new screen and replace the current one
  static void navigateAndReplace(BuildContext context, Widget screen) {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (context) => screen));
  }

  /// Navigate to a new screen
  static void navigateTo(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => screen));
  }

  /// Navigate to a new screen and clear all previous screens
  static void navigateAndClearAll(BuildContext context, Widget screen) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => screen),
      (route) => false,
    );
  }

  /// Go back to the previous screen
  static void goBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  /// Go back with a result
  static void goBackWithResult<T>(BuildContext context, T result) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(result);
    }
  }

  /// Navigate to a named route
  static void navigateToNamed(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    Navigator.of(context).pushNamed(routeName, arguments: arguments);
  }

  /// Navigate to a named route and replace the current one
  static void navigateToNamedAndReplace(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    Navigator.of(context).pushReplacementNamed(routeName, arguments: arguments);
  }

  /// Navigate to a named route and clear all previous screens
  static void navigateToNamedAndClearAll(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  /// Check if we can go back
  static bool canGoBack(BuildContext context) {
    return Navigator.of(context).canPop();
  }

  /// Get current route name
  static String? getCurrentRouteName(BuildContext context) {
    return ModalRoute.of(context)?.settings.name;
  }

  /// Show a dialog
  static Future<T?> showDialog<T>({
    required BuildContext context,
    required Widget Function(BuildContext) builder,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      builder: builder,
      barrierDismissible: barrierDismissible,
    );
  }

  /// Show a bottom sheet
  static Future<T?> showBottomSheet<T>({
    required BuildContext context,
    required Widget Function(BuildContext) builder,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      builder: builder,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
    );
  }

  /// Navigate to a new screen and replace the current one (alias)
  static void replaceTo(BuildContext context, dynamic screenOrRoute) {
    if (screenOrRoute is String) {
      navigateToNamedAndReplace(context, screenOrRoute);
    } else {
      navigateAndReplace(context, screenOrRoute);
    }
  }

  /// Navigate to a new screen and clear all previous screens (alias)
  static void clearAndNavigateTo(BuildContext context, dynamic screenOrRoute) {
    if (screenOrRoute is String) {
      navigateToNamedAndClearAll(context, screenOrRoute);
    } else {
      navigateAndClearAll(context, screenOrRoute);
    }
  }
}
