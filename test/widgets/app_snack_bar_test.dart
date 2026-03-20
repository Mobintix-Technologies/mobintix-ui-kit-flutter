import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

void main() {
  group('AppSnackBar', () {
    Widget buildApp({required Widget Function(BuildContext) onBuild}) {
      final theme = AppTheme.light();
      return MaterialApp(
        home: AppThemeScope(
          theme: theme,
          child: Scaffold(
            body: Builder(builder: (ctx) => onBuild(ctx)),
          ),
        ),
      );
    }

    testWidgets('shows info snackbar', (tester) async {
      await tester.pumpWidget(buildApp(
        onBuild: (ctx) => TextButton(
          onPressed: () => AppSnackBar.show(
            ctx,
            message: 'Info message',
            variant: AppSnackBarVariant.info,
          ),
          child: const Text('Show'),
        ),
      ));
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Info message'), findsOneWidget);
    });

    testWidgets('shows success snackbar', (tester) async {
      await tester.pumpWidget(buildApp(
        onBuild: (ctx) => TextButton(
          onPressed: () => AppSnackBar.show(
            ctx,
            message: 'Success!',
            variant: AppSnackBarVariant.success,
          ),
          child: const Text('Show'),
        ),
      ));
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Success!'), findsOneWidget);
    });

    testWidgets('shows error snackbar', (tester) async {
      await tester.pumpWidget(buildApp(
        onBuild: (ctx) => TextButton(
          onPressed: () => AppSnackBar.show(
            ctx,
            message: 'Error occurred',
            variant: AppSnackBarVariant.error,
          ),
          child: const Text('Show'),
        ),
      ));
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Error occurred'), findsOneWidget);
    });

    testWidgets('shows warning snackbar', (tester) async {
      await tester.pumpWidget(buildApp(
        onBuild: (ctx) => TextButton(
          onPressed: () => AppSnackBar.show(
            ctx,
            message: 'Be careful',
            variant: AppSnackBarVariant.warning,
          ),
          child: const Text('Show'),
        ),
      ));
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Be careful'), findsOneWidget);
    });

    testWidgets('shows snackbar with action', (tester) async {
      await tester.pumpWidget(buildApp(
        onBuild: (ctx) => TextButton(
          onPressed: () => AppSnackBar.show(
            ctx,
            message: 'Deleted',
            variant: AppSnackBarVariant.error,
            action: SnackBarAction(label: 'UNDO', onPressed: () {}),
          ),
          child: const Text('Show'),
        ),
      ));
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('UNDO'), findsOneWidget);
    });
  });
}
