import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppRadioGroup', () {
    const options = [
      AppRadioOption(value: 'a', label: 'Option A'),
      AppRadioOption(value: 'b', label: 'Option B'),
      AppRadioOption(value: 'c', label: 'Option C'),
    ];

    testWidgets('renders all options', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppRadioGroup<String>(
            value: 'a',
            options: options,
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('Option A'), findsOneWidget);
      expect(find.text('Option B'), findsOneWidget);
      expect(find.text('Option C'), findsOneWidget);
    });

    testWidgets('renders subtitles when provided', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppRadioGroup<String>(
            value: 'x',
            options: const [
              AppRadioOption(value: 'x', label: 'Fast', subtitle: '1-2 days'),
              AppRadioOption(value: 'y', label: 'Slow', subtitle: '5-7 days'),
            ],
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('1-2 days'), findsOneWidget);
      expect(find.text('5-7 days'), findsOneWidget);
    });

    testWidgets('calls onChanged on tap', (tester) async {
      String? selected;
      await tester.pumpWidget(
        wrapWithTheme(
          AppRadioGroup<String>(
            value: 'a',
            options: options,
            onChanged: (v) => selected = v,
          ),
        ),
      );
      await tester.tap(find.text('Option B'));
      expect(selected, 'b');
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          AppRadioGroup<String>(
            value: 'a',
            options: options,
            onChanged: (_) {},
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
