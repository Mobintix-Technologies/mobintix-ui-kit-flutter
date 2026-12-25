import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppSwitch', () {
    testWidgets('renders with label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppSwitch(value: true, onChanged: (_) {}, label: 'Notifications'),
        ),
      );
      expect(find.text('Notifications'), findsOneWidget);
      expect(find.byType(Switch), findsOneWidget);
    });

    testWidgets('renders subtitle when provided', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppSwitch(
            value: false,
            onChanged: (_) {},
            label: 'Dark Mode',
            subtitle: 'Use dark theme',
          ),
        ),
      );
      expect(find.text('Dark Mode'), findsOneWidget);
      expect(find.text('Use dark theme'), findsOneWidget);
    });

    testWidgets('toggles value on tap', (tester) async {
      bool toggled = false;
      await tester.pumpWidget(
        wrapWithTheme(
          AppSwitch(
            value: false,
            onChanged: (v) => toggled = v,
            label: 'Toggle me',
          ),
        ),
      );
      await tester.tap(find.byType(Switch));
      expect(toggled, isTrue);
    });

    testWidgets('renders without label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(AppSwitch(value: true, onChanged: (_) {})),
      );
      expect(find.byType(Switch), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          AppSwitch(value: true, onChanged: (_) {}, label: 'Test'),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
