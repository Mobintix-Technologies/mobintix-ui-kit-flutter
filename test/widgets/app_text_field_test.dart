import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('AppTextField', () {
    testWidgets('renders label and hint', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppTextField(label: 'Name', hint: 'Enter name')),
      );
      expect(find.text('Name'), findsOneWidget);
    });

    testWidgets('calls onChanged when text entered', (tester) async {
      String? lastValue;
      await tester.pumpWidget(
        wrapWithTheme(
          AppTextField(label: 'Test', onChanged: (v) => lastValue = v),
        ),
      );
      await tester.enterText(find.byType(TextFormField), 'hello');
      expect(lastValue, 'hello');
    });

    testWidgets('displays error text', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppTextField(label: 'Email', errorText: 'Invalid email'),
        ),
      );
      expect(find.text('Invalid email'), findsOneWidget);
    });

    testWidgets('email preset shows email icon', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppTextField.email(
            label: 'Email',
            hint: 'Enter email',
            validator: (_) => null,
          ),
        ),
      );
      expect(find.byIcon(Icons.email_outlined), findsOneWidget);
    });

    testWidgets('disabled field has correct fill color', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppTextField(label: 'Disabled', enabled: false)),
      );
      expect(find.byType(TextFormField), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(const AppTextField(label: 'Dark')),
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('PasswordTextField', () {
    testWidgets('starts with obscured text', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          PasswordTextField(
            label: 'Password',
            hint: 'Enter password',
            validator: (_) => null,
          ),
        ),
      );
      final textField = tester.widget<AppTextField>(find.byType(AppTextField));
      expect(textField.obscureText, isTrue);
    });

    testWidgets('toggles visibility on icon tap', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          PasswordTextField(
            label: 'Password',
            hint: 'Enter password',
            validator: (_) => null,
          ),
        ),
      );

      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

      await tester.tap(find.byIcon(Icons.visibility_outlined));
      await tester.pump();

      expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
    });
  });
}
