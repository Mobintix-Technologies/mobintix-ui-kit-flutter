import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

void main() {
  group('AppSnackBar', () {
    Widget buildApp({required Widget Function(BuildContext) onBuild}) {
      final theme = AppTheme.light();
      return MaterialApp(
        home: AppThemeScope(
          theme: theme,
          child: Scaffold(body: Builder(builder: (ctx) => onBuild(ctx))),
        ),
      );
    }

    testWidgets('shows info snackbar', (tester) async {
      await tester.pumpWidget(
        buildApp(
          onBuild: (ctx) => TextButton(
            onPressed: () => AppSnackBar.show(
              ctx,
              message: 'Info message',
              variant: AppSnackBarVariant.info,
            ),
            child: const Text('Show'),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Info message'), findsOneWidget);
    });

    testWidgets('shows success snackbar', (tester) async {
      await tester.pumpWidget(
        buildApp(
          onBuild: (ctx) => TextButton(
            onPressed: () => AppSnackBar.show(
              ctx,
              message: 'Success!',
              variant: AppSnackBarVariant.success,
            ),
            child: const Text('Show'),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Success!'), findsOneWidget);
    });

    testWidgets('shows error snackbar', (tester) async {
      await tester.pumpWidget(
        buildApp(
          onBuild: (ctx) => TextButton(
            onPressed: () => AppSnackBar.show(
              ctx,
              message: 'Error occurred',
              variant: AppSnackBarVariant.error,
            ),
            child: const Text('Show'),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Error occurred'), findsOneWidget);
    });

    testWidgets('shows warning snackbar', (tester) async {
      await tester.pumpWidget(
        buildApp(
          onBuild: (ctx) => TextButton(
            onPressed: () => AppSnackBar.show(
              ctx,
              message: 'Be careful',
              variant: AppSnackBarVariant.warning,
            ),
            child: const Text('Show'),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Be careful'), findsOneWidget);
    });

    testWidgets('positions error snackbar at top-right fitting content width', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          onBuild: (ctx) => TextButton(
            onPressed: () => AppSnackBar.show(
              ctx,
              message: 'Invalid login',
              variant: AppSnackBarVariant.error,
            ),
            child: const Text('Show'),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();

      final surface = find.byKey(const ValueKey('app_snack_bar_surface'));
      expect(surface, findsOneWidget);

      final rect = tester.getRect(surface);
      final screenSize = tester.getSize(find.byType(MaterialApp));

      // Content-fitted width: short copy must hug the message, not the 420 max.
      expect(rect.width, lessThan(240));
      expect(rect.width, lessThan(screenSize.width * 0.6));
      // Anchored top-right, below the app bar / status bar.
      expect(rect.top, greaterThanOrEqualTo(kToolbarHeight));
      expect(rect.top, lessThan(kToolbarHeight + 48));
      expect(screenSize.width - rect.right, lessThanOrEqualTo(32));
    });

    testWidgets('wraps long snackbar copy up to max width', (tester) async {
      const longMessage =
          'Complete identity, plan dates, and admin login before creating the vendor.';
      await tester.pumpWidget(
        buildApp(
          onBuild: (ctx) => TextButton(
            onPressed: () => AppSnackBar.show(
              ctx,
              message: longMessage,
              variant: AppSnackBarVariant.error,
            ),
            child: const Text('Show'),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();

      final surface = find.byKey(const ValueKey('app_snack_bar_surface'));
      final rect = tester.getRect(surface);
      expect(rect.width, lessThanOrEqualTo(420));
      expect(rect.width, greaterThan(240));
      expect(find.text(longMessage), findsOneWidget);
    });

    testWidgets('clears status bar using viewPadding', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(390, 844),
              padding: EdgeInsets.zero,
              viewPadding: EdgeInsets.only(top: 47),
            ),
            child: AppThemeScope(
              theme: AppTheme.light(),
              child: Scaffold(
                body: Builder(
                  builder: (ctx) => TextButton(
                    onPressed: () => AppSnackBar.show(
                      ctx,
                      message: 'Enter slug, app name, and form header.',
                      variant: AppSnackBarVariant.error,
                    ),
                    child: const Text('Show'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();

      final rect = tester.getRect(
        find.byKey(const ValueKey('app_snack_bar_surface')),
      );
      final screenSize = tester.getSize(find.byType(MaterialApp));
      // Widget tests have no platform status bar; still sit below the app bar.
      expect(rect.top, greaterThanOrEqualTo(kToolbarHeight));
      expect(screenSize.width - rect.right, lessThanOrEqualTo(32));
    });

    testWidgets('shows snackbar with action', (tester) async {
      await tester.pumpWidget(
        buildApp(
          onBuild: (ctx) => TextButton(
            onPressed: () => AppSnackBar.show(
              ctx,
              message: 'Deleted',
              variant: AppSnackBarVariant.error,
              action: SnackBarAction(label: 'UNDO', onPressed: () {}),
            ),
            child: const Text('Show'),
          ),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('UNDO'), findsOneWidget);
    });
  });
}
