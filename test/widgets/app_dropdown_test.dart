import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppDropdown', () {
    const options = [
      AppDropdownOption(value: 'us', label: 'United States'),
      AppDropdownOption(value: 'uk', label: 'United Kingdom'),
    ];

    testWidgets('renders with label and hint', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppDropdown<String>(
            value: null,
            label: 'Country',
            hint: 'Select a country',
            options: options,
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('Country'), findsOneWidget);
      expect(find.text('Select a country'), findsOneWidget);
    });

    testWidgets('renders selected value', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppDropdown<String>(value: 'us', options: options, onChanged: (_) {}),
        ),
      );
      expect(find.text('United States'), findsOneWidget);
    });

    testWidgets('shows error text', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppDropdown<String>(
            value: null,
            options: options,
            errorText: 'Required',
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('Required'), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          AppDropdown<String>(value: 'uk', options: options, onChanged: (_) {}),
        ),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('does not open when disabled', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppDropdown<String>(
            value: 'us',
            options: options,
            enabled: false,
            onChanged: (_) {},
          ),
        ),
      );
      await tester.tap(find.text('United States'));
      await tester.pumpAndSettle();
      expect(find.text('United Kingdom'), findsNothing);
    });
  });
}
