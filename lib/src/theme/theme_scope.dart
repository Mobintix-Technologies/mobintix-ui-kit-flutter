import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_durations.dart';
import 'app_sizing.dart';
import 'app_spacing.dart';
import 'app_theme.dart';
import 'app_typography.dart';

/// InheritedWidget for providing AppTheme to the widget tree.
///
/// This allows ui_kit components to access theming without depending
/// on any external state management (Riverpod, Provider, etc.).
///
/// The hosting app wraps its widget tree with [AppThemeScope] and provides
/// the theme. This decouples ui_kit from the state management layer.
///
/// Example usage:
/// ```dart
/// AppThemeScope(
///   theme: myAppTheme,
///   child: MaterialApp(...),
/// )
/// ```
class AppThemeScope extends InheritedWidget {
  final AppTheme theme;

  const AppThemeScope({
    super.key,
    required this.theme,
    required super.child,
  });

  /// Get the current theme from context.
  ///
  /// Throws if no [AppThemeScope] is found in the widget tree.
  static AppTheme of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppThemeScope>();
    if (scope == null) {
      throw FlutterError(
        'AppThemeScope.of() called with a context that does not contain an AppThemeScope.\n'
        'Ensure you have wrapped your app with AppThemeScope:\n'
        '\n'
        'AppThemeScope(\n'
        '  theme: yourTheme,\n'
        '  child: MaterialApp(...),\n'
        ')\n',
      );
    }
    return scope.theme;
  }

  /// Get the current theme from context, or null if not found.
  static AppTheme? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppThemeScope>()?.theme;
  }

  @override
  bool updateShouldNotify(AppThemeScope oldWidget) {
    return theme != oldWidget.theme;
  }
}

/// Extension for easy theme access from BuildContext.
extension AppThemeContext on BuildContext {
  /// Get the current AppTheme.
  AppTheme get appTheme => AppThemeScope.of(this);

  /// Get AppColors from current theme.
  AppColors get appColors => appTheme.colors;

  /// Get AppTypography from current theme.
  AppTypography get appTypography => appTheme.typography;

  /// Get AppSpacing from current theme.
  AppSpacing get appSpacing => appTheme.spacing;

  /// Get AppRadius from current theme.
  AppRadius get appRadius => appTheme.radius;

  /// Get AppShadows from current theme.
  AppShadows get appShadows => appTheme.shadows;

  /// Get AppDurations from current theme.
  AppDurations get appDurations => appTheme.durations;

  /// Get AppSizing from current theme.
  AppSizing get appSizing => appTheme.sizing;
}

/// Builder widget for theme-aware building.
///
/// Alternative to using context extensions when you need the theme
/// in a builder pattern.
class ThemeBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, AppTheme theme) builder;

  const ThemeBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return builder(context, AppThemeScope.of(context));
  }
}
