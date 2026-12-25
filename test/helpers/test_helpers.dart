import 'package:material_ui/material_ui.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

/// Wraps a widget with [AppThemeScope] and [MaterialApp] for testing.
Widget wrapWithTheme(Widget child, {AppTheme? theme}) {
  final t = theme ?? AppTheme.light();
  return MaterialApp(
    theme: t.toThemeData(),
    home: AppThemeScope(
      theme: t,
      child: Scaffold(body: Center(child: child)),
    ),
  );
}

/// Wraps a widget with dark theme for testing.
Widget wrapWithDarkTheme(Widget child) {
  return wrapWithTheme(child, theme: AppTheme.dark());
}
