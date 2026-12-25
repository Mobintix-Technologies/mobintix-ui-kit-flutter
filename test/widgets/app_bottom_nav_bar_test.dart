import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppBottomNavBar', () {
    const items = [
      AppBottomNavItem(icon: Icons.home, label: 'Home'),
      AppBottomNavItem(icon: Icons.search, label: 'Search'),
      AppBottomNavItem(icon: Icons.person, label: 'Profile'),
    ];

    testWidgets('renders all items', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          Scaffold(
            bottomNavigationBar: AppBottomNavBar(
              currentIndex: 0,
              items: items,
              onTap: (_) {},
            ),
          ),
        ),
      );
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Search'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('calls onTap with correct index', (tester) async {
      int? tapped;
      await tester.pumpWidget(
        wrapWithTheme(
          Scaffold(
            bottomNavigationBar: AppBottomNavBar(
              currentIndex: 0,
              items: items,
              onTap: (i) => tapped = i,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Search'));
      expect(tapped, 1);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          Scaffold(
            bottomNavigationBar: AppBottomNavBar(
              currentIndex: 0,
              items: items,
              onTap: (_) {},
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
