import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  testWidgets('PageHeader renders icon, title, and subtitle', (tester) async {
    await tester.pumpWidget(
      wrapWithTheme(
        const PageHeader(
          icon: Icons.lock_outline,
          title: 'Sign in',
          subtitle: 'Enter your credentials',
        ),
      ),
    );

    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Enter your credentials'), findsOneWidget);
  });

  testWidgets('FormScreenLayout centers child within safe area',
      (tester) async {
    await tester.pumpWidget(
      wrapWithTheme(
        const FormScreenLayout(
          child: Text('Form content'),
        ),
      ),
    );

    expect(find.byType(SafeArea), findsOneWidget);
    expect(find.text('Form content'), findsOneWidget);
  });
}
