import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppThemeScope', () {
    testWidgets('of() provides theme to descendants', (tester) async {
      late AppTheme capturedTheme;
      await tester.pumpWidget(
        wrapWithTheme(
          Builder(
            builder: (context) {
              capturedTheme = AppThemeScope.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(capturedTheme, equals(AppTheme.light()));
    });

    testWidgets('maybeOf() returns null when no scope', (tester) async {
      AppTheme? result;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              result = AppThemeScope.maybeOf(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, isNull);
    });

    testWidgets('context extensions provide correct values', (tester) async {
      late AppColors colors;
      late AppSpacing spacing;
      late AppSizing sizing;
      late AppDurations durations;

      await tester.pumpWidget(
        wrapWithTheme(
          Builder(
            builder: (context) {
              colors = context.appColors;
              spacing = context.appSpacing;
              sizing = context.appSizing;
              durations = context.appDurations;
              return const SizedBox();
            },
          ),
        ),
      );

      final theme = AppTheme.light();
      expect(colors, equals(theme.colors));
      expect(spacing, equals(theme.spacing));
      expect(sizing, equals(theme.sizing));
      expect(durations, equals(theme.durations));
    });

    testWidgets('updateShouldNotify returns true for different themes', (
      tester,
    ) async {
      final light = AppTheme.light();
      final dark = AppTheme.dark();

      final oldWidget = AppThemeScope(theme: light, child: const SizedBox());
      final newWidget = AppThemeScope(theme: dark, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    testWidgets('updateShouldNotify returns false for same theme', (
      tester,
    ) async {
      final light = AppTheme.light();

      final oldWidget = AppThemeScope(theme: light, child: const SizedBox());
      final newWidget = AppThemeScope(theme: light, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isFalse);
    });
  });

  group('ThemeBuilder', () {
    testWidgets('provides theme to builder callback', (tester) async {
      late AppTheme capturedTheme;

      await tester.pumpWidget(
        wrapWithTheme(
          ThemeBuilder(
            builder: (context, theme) {
              capturedTheme = theme;
              return const SizedBox();
            },
          ),
        ),
      );

      expect(capturedTheme, equals(AppTheme.light()));
    });
  });
}
