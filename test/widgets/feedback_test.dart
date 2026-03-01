import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('LoadingIndicator', () {
    testWidgets('renders progress indicator', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const LoadingIndicator(),
      ));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(wrapWithDarkTheme(
        const LoadingIndicator(size: 40),
      ));
      expect(tester.takeException(), isNull);
    });

    testWidgets('has Semantics label', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const LoadingIndicator(semanticLabel: 'Loading data'),
      ));
      expect(find.bySemanticsLabel('Loading data'), findsOneWidget);
    });
  });

  group('LoadingOverlay', () {
    testWidgets('renders message when provided', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const LoadingOverlay(message: 'Please wait...'),
      ));
      expect(find.text('Please wait...'), findsOneWidget);
    });

    testWidgets('renders without message', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const LoadingOverlay(),
      ));
      expect(find.byType(LoadingIndicator), findsOneWidget);
    });
  });

  group('EmptyState', () {
    testWidgets('renders title', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const EmptyState(title: 'No items'),
      ));
      expect(find.text('No items'), findsOneWidget);
    });

    testWidgets('renders description', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const EmptyState(
          title: 'Empty',
          description: 'Nothing to show',
        ),
      ));
      expect(find.text('Nothing to show'), findsOneWidget);
    });

    testWidgets('renders action button when provided', (tester) async {
      var tapped = false;
      await tester.pumpWidget(wrapWithTheme(
        EmptyState(
          title: 'Empty',
          actionLabel: 'Add Item',
          onAction: () => tapped = true,
        ),
      ));
      expect(find.text('Add Item'), findsOneWidget);
      await tester.tap(find.text('Add Item'));
      expect(tapped, isTrue);
    });

    testWidgets('renders icon when provided', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const EmptyState(title: 'Empty', icon: Icons.inbox),
      ));
      expect(find.byIcon(Icons.inbox), findsOneWidget);
    });
  });

  group('ErrorState', () {
    testWidgets('renders title', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const ErrorState(title: 'Oops'),
      ));
      expect(find.text('Oops'), findsOneWidget);
    });

    testWidgets('renders action button', (tester) async {
      var tapped = false;
      await tester.pumpWidget(wrapWithTheme(
        ErrorState(
          title: 'Error',
          actionLabel: 'Retry',
          onAction: () => tapped = true,
        ),
      ));
      await tester.tap(find.text('Retry'));
      expect(tapped, isTrue);
    });

    testWidgets('does not render action when label missing', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        ErrorState(
          title: 'Error',
          onAction: () {},
        ),
      ));
      expect(find.byType(AppButton), findsNothing);
    });
  });
}
