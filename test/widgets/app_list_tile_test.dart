import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppListTile', () {
    testWidgets('renders title', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppListTile(title: 'Settings'),
      ));
      expect(find.text('Settings'), findsOneWidget);
    });

    testWidgets('renders subtitle', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppListTile(
          title: 'Account',
          subtitle: 'Manage your account',
        ),
      ));
      expect(find.text('Manage your account'), findsOneWidget);
    });

    testWidgets('renders leading and trailing', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppListTile(
          leading: Icon(Icons.person),
          title: 'Profile',
          trailing: Icon(Icons.arrow_forward),
        ),
      ));
      expect(find.byIcon(Icons.person), findsOneWidget);
      expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
    });

    testWidgets('shows chevron when onTap provided without trailing',
        (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        AppListTile(
          title: 'Tap me',
          onTap: () {},
        ),
      ));
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('responds to tap', (tester) async {
      var tapped = false;
      await tester.pumpWidget(wrapWithTheme(
        AppListTile(
          title: 'Tap me',
          onTap: () => tapped = true,
        ),
      ));
      await tester.tap(find.byType(InkWell));
      expect(tapped, isTrue);
    });

    testWidgets('shows divider when showDivider is true', (tester) async {
      await tester.pumpWidget(wrapWithTheme(
        const AppListTile(
          title: 'With Divider',
          showDivider: true,
        ),
      ));
      expect(find.byType(Divider), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(wrapWithDarkTheme(
        const AppListTile(title: 'Dark'),
      ));
      expect(tester.takeException(), isNull);
    });
  });
}
