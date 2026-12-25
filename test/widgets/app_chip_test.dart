import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppChip', () {
    testWidgets('renders label', (tester) async {
      await tester.pumpWidget(wrapWithTheme(const AppChip(label: 'Flutter')));
      expect(find.text('Flutter'), findsOneWidget);
    });

    testWidgets('renders selected state', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppChip(label: 'Selected', selected: true, onSelected: (_) {}),
        ),
      );
      final chip = tester.widget<FilterChip>(find.byType(FilterChip));
      expect(chip.selected, isTrue);
    });

    testWidgets('calls onSelected', (tester) async {
      bool? selected;
      await tester.pumpWidget(
        wrapWithTheme(
          AppChip(label: 'Tap me', onSelected: (v) => selected = v),
        ),
      );
      await tester.tap(find.byType(FilterChip));
      await tester.pumpAndSettle();
      expect(selected, isNotNull);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(wrapWithDarkTheme(const AppChip(label: 'Dark')));
      expect(tester.takeException(), isNull);
    });
  });

  group('AppChipGroup', () {
    testWidgets('renders all options', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppChipGroup(
            options: const ['A', 'B', 'C'],
            selected: const {'A'},
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);
    });

    testWidgets('toggles selection', (tester) async {
      Set<String>? result;
      await tester.pumpWidget(
        wrapWithTheme(
          AppChipGroup(
            options: const ['X', 'Y'],
            selected: const {'X'},
            onChanged: (v) => result = v,
          ),
        ),
      );
      await tester.tap(find.text('Y'));
      await tester.pumpAndSettle();
      expect(result, contains('Y'));
    });
  });
}
