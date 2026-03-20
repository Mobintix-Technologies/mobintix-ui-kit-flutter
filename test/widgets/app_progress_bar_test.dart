import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppProgressBar', () {
    testWidgets('renders determinate progress', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppProgressBar(value: 0.5),
      ));
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('renders indeterminate progress', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppProgressBar(),
      ));
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('shows label', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppProgressBar(
          value: 0.7,
          label: 'Uploading...',
        ),
      ));
      expect(find.text('Uploading...'), findsOneWidget);
    });

    testWidgets('shows percentage', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppProgressBar(
          value: 0.75,
          showPercentage: true,
        ),
      ));
      expect(find.text('75%'), findsOneWidget);
    });

    testWidgets('shows label and percentage together', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppProgressBar(
          value: 0.33,
          label: 'Progress',
          showPercentage: true,
        ),
      ));
      expect(find.text('Progress'), findsOneWidget);
      expect(find.text('33%'), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(wrapWithDarkTheme(
        const AppProgressBar(value: 0.5, label: 'Dark'),
      ));
      expect(tester.takeException(), isNull);
    });
  });
}
