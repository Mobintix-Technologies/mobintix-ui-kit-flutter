import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppCheckbox', () {
    testWidgets('renders with label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppCheckbox(value: false, onChanged: (_) {}, label: 'Agree to terms'),
        ),
      );
      expect(find.text('Agree to terms'), findsOneWidget);
      expect(find.byType(Checkbox), findsOneWidget);
    });

    testWidgets('renders subtitle', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppCheckbox(
            value: true,
            onChanged: (_) {},
            label: 'Newsletter',
            subtitle: 'Get weekly updates',
          ),
        ),
      );
      expect(find.text('Get weekly updates'), findsOneWidget);
    });

    testWidgets('toggles value on checkbox tap', (tester) async {
      bool? checked;
      await tester.pumpWidget(
        wrapWithTheme(
          AppCheckbox(
            value: false,
            onChanged: (v) => checked = v,
            label: 'Check me',
          ),
        ),
      );
      await tester.tap(find.byType(Checkbox));
      expect(checked, isTrue);
    });

    testWidgets('supports tristate', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppCheckbox(
            value: null,
            tristate: true,
            onChanged: (_) {},
            label: 'Select all',
          ),
        ),
      );
      expect(find.byType(Checkbox), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          AppCheckbox(value: true, onChanged: (_) {}, label: 'Dark'),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
