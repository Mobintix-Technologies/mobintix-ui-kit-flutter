import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppCard', () {
    testWidgets('renders child', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppCard(child: Text('Content'))),
      );
      expect(find.text('Content'), findsOneWidget);
    });

    testWidgets('responds to tap when onTap provided', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrapWithTheme(
          AppCard(onTap: () => tapped = true, child: const Text('Tap me')),
        ),
      );
      await tester.tap(find.byType(InkWell));
      expect(tapped, isTrue);
    });

    testWidgets('uses semantic label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppCard(semanticLabel: 'Card info', child: Text('Test')),
        ),
      );
      final semantics = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.label == 'Card info',
      );
      expect(semantics, findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(const AppCard(child: Text('Dark'))),
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('ListDetailCard', () {
    testWidgets('renders title and trailing', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const ListDetailCard(
            title: 'Coffee',
            subtitle: 'Starbucks',
            trailing: Text('-\$4.50'),
          ),
        ),
      );
      expect(find.text('Coffee'), findsOneWidget);
      expect(find.text('-\$4.50'), findsOneWidget);
    });

    testWidgets('renders caption when provided', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const ListDetailCard(
            title: 'Payment',
            subtitle: 'Desc',
            caption: 'Jan 15',
          ),
        ),
      );
      expect(find.text('Jan 15'), findsOneWidget);
    });

    testWidgets('renders leading widget', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const ListDetailCard(leading: Icon(Icons.star), title: 'Favourite'),
        ),
      );
      expect(find.byIcon(Icons.star), findsOneWidget);
    });

    testWidgets('uses semantic label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const ListDetailCard(title: 'Item', semanticLabel: 'Custom label'),
        ),
      );
      final semantics = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.label == 'Custom label',
      );
      expect(semantics, findsOneWidget);
    });
  });
}
