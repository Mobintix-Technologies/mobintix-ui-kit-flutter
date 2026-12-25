import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

Widget _wrapWithTabController(Widget child, {int length = 3}) {
  return wrapWithTheme(DefaultTabController(length: length, child: child));
}

void main() {
  group('AppTabBar', () {
    testWidgets('renders all tabs', (tester) async {
      await tester.pumpWidget(
        _wrapWithTabController(
          const AppTabBar(
            tabs: [
              AppTab(label: 'Tab 1'),
              AppTab(label: 'Tab 2'),
              AppTab(label: 'Tab 3'),
            ],
          ),
        ),
      );
      expect(find.text('Tab 1'), findsOneWidget);
      expect(find.text('Tab 2'), findsOneWidget);
      expect(find.text('Tab 3'), findsOneWidget);
    });

    testWidgets('renders tabs with icons', (tester) async {
      await tester.pumpWidget(
        _wrapWithTabController(
          const AppTabBar(
            tabs: [
              AppTab(label: 'Home', icon: Icons.home),
              AppTab(label: 'Search', icon: Icons.search),
              AppTab(label: 'Profile', icon: Icons.person),
            ],
          ),
        ),
      );
      expect(find.byIcon(Icons.home), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('calls onTap', (tester) async {
      int? tapped;
      await tester.pumpWidget(
        _wrapWithTabController(
          AppTabBar(
            tabs: const [
              AppTab(label: 'A'),
              AppTab(label: 'B'),
              AppTab(label: 'C'),
            ],
            onTap: (i) => tapped = i,
          ),
        ),
      );
      await tester.tap(find.text('B'));
      expect(tapped, 1);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          const DefaultTabController(
            length: 2,
            child: AppTabBar(
              tabs: [
                AppTab(label: 'A'),
                AppTab(label: 'B'),
              ],
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
