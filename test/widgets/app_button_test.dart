import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppButton', () {
    testWidgets('renders text and responds to tap', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrapWithTheme(
          AppButton.primary(text: 'Continue', onPressed: () => tapped = true),
        ),
      );
      expect(find.text('Continue'), findsOneWidget);
      await tester.tap(find.byType(AppButton));
      expect(tapped, isTrue);
    });

    testWidgets('shows loading indicator when isLoading', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppButton.primary(text: 'Submit', isLoading: true)),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('disables tap when isLoading', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrapWithTheme(
          AppButton.primary(
            text: 'Go',
            isLoading: true,
            onPressed: () => tapped = true,
          ),
        ),
      );
      await tester.tap(find.byType(ElevatedButton));
      expect(tapped, isFalse);
    });

    testWidgets('renders with leading icon', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppButton.primary(text: 'Add', leadingIcon: Icons.add),
        ),
      );
      expect(find.byIcon(Icons.add), findsOneWidget);
      expect(find.text('Add'), findsOneWidget);
    });

    testWidgets('renders with trailing icon', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppButton.primary(
            text: 'Next',
            trailingIcon: Icons.arrow_forward,
          ),
        ),
      );
      expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
    });

    testWidgets('renders in dark theme without error', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(const AppButton.danger(text: 'Delete')),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Delete'), findsOneWidget);
    });

    testWidgets('all variants render without error', (tester) async {
      for (final variant in AppButtonVariant.values) {
        await tester.pumpWidget(
          wrapWithTheme(AppButton(text: 'Test', variant: variant)),
        );
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('isFullWidth expands to fill width', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppButton.primary(text: 'Full', isFullWidth: true)),
      );
      final sizedBox = tester.widget<SizedBox>(
        find.descendant(
          of: find.byType(ConstrainedBox),
          matching: find.byType(SizedBox),
        ),
      );
      expect(sizedBox.width, double.infinity);
    });

    testWidgets('has Semantics wrapper', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppButton.primary(text: 'Click')),
      );
      expect(find.bySemanticsLabel('Click'), findsWidgets);
    });
  });
}
