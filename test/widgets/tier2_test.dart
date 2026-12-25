import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  // ─── AppExpansionTile ─────────────────────────────────────────────
  group('AppExpansionTile', () {
    testWidgets('renders title', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppExpansionTile(title: 'FAQ', children: [Text('Answer')]),
        ),
      );
      expect(find.text('FAQ'), findsOneWidget);
    });

    testWidgets('expands to show children', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppExpansionTile(
            title: 'Expand me',
            children: [Text('Hidden content')],
          ),
        ),
      );
      await tester.tap(find.text('Expand me'));
      await tester.pumpAndSettle();
      expect(find.text('Hidden content'), findsOneWidget);
    });

    testWidgets('renders initially expanded', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppExpansionTile(
            title: 'Open',
            initiallyExpanded: true,
            children: [Text('Visible')],
          ),
        ),
      );
      expect(find.text('Visible'), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          const AppExpansionTile(title: 'Dark', children: [Text('x')]),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── SectionHeader ────────────────────────────────────────────────
  group('SectionHeader', () {
    testWidgets('renders title', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const SectionHeader(title: 'Recent')),
      );
      expect(find.text('Recent'), findsOneWidget);
    });

    testWidgets('renders action label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          SectionHeader(
            title: 'Orders',
            actionLabel: 'See All',
            onAction: () {},
          ),
        ),
      );
      expect(find.text('See All'), findsOneWidget);
    });

    testWidgets('calls onAction', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrapWithTheme(
          SectionHeader(
            title: 'T',
            actionLabel: 'Go',
            onAction: () => tapped = true,
          ),
        ),
      );
      await tester.tap(find.text('Go'));
      expect(tapped, isTrue);
    });
  });

  // ─── AppPopupMenu ─────────────────────────────────────────────────
  group('AppPopupMenu', () {
    testWidgets('renders menu icon', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppPopupMenu<String>(
            items: const [AppPopupMenuItem(value: 'edit', label: 'Edit')],
            onSelected: (_) {},
          ),
        ),
      );
      expect(find.byIcon(Icons.more_vert), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          AppPopupMenu<String>(
            items: const [AppPopupMenuItem(value: 'x', label: 'X')],
            onSelected: (_) {},
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── AppDatePicker ────────────────────────────────────────────────
  group('AppDatePicker', () {
    testWidgets('renders label and hint', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppDatePicker(label: 'DOB', hint: 'Select date', onChanged: (_) {}),
        ),
      );
      expect(find.text('DOB'), findsOneWidget);
      expect(find.text('Select date'), findsOneWidget);
    });

    testWidgets('displays selected date', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppDatePicker(value: DateTime(2025, 6, 15), onChanged: (_) {}),
        ),
      );
      expect(find.text('15/06/2025'), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(AppDatePicker(onChanged: (_) {})),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── AppTimePicker ────────────────────────────────────────────────
  group('AppTimePicker', () {
    testWidgets('renders label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(AppTimePicker(label: 'Time', onChanged: (_) {})),
      );
      expect(find.text('Time'), findsOneWidget);
    });

    testWidgets('displays selected time', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppTimePicker(
            value: const TimeOfDay(hour: 14, minute: 30),
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('2:30 PM'), findsOneWidget);
    });
  });

  // ─── AppBanner ────────────────────────────────────────────────────
  group('AppBanner', () {
    testWidgets('renders message', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppBanner(message: 'Trial expires')),
      );
      expect(find.text('Trial expires'), findsOneWidget);
    });

    testWidgets('renders dismiss button', (tester) async {
      var dismissed = false;
      await tester.pumpWidget(
        wrapWithTheme(
          AppBanner(message: 'Dismiss me', onDismiss: () => dismissed = true),
        ),
      );
      await tester.tap(find.byIcon(Icons.close));
      expect(dismissed, isTrue);
    });

    testWidgets('renders all variants without error', (tester) async {
      for (final v in AppBannerVariant.values) {
        await tester.pumpWidget(
          wrapWithTheme(AppBanner(message: 'Test', variant: v)),
        );
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          const AppBanner(message: 'Dark', variant: AppBannerVariant.warning),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── AppStepper ───────────────────────────────────────────────────
  group('AppStepper', () {
    testWidgets('renders all step labels', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppStepper(
            currentStep: 1,
            steps: [
              AppStepItem(label: 'A'),
              AppStepItem(label: 'B'),
              AppStepItem(label: 'C'),
            ],
          ),
        ),
      );
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);
    });

    testWidgets('shows check for completed steps', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppStepper(
            currentStep: 2,
            steps: [
              AppStepItem(label: 'Done'),
              AppStepItem(label: 'Done2'),
              AppStepItem(label: 'Current'),
            ],
          ),
        ),
      );
      expect(find.byIcon(Icons.check), findsNWidgets(2));
    });
  });

  // ─── AppSegmentedControl ──────────────────────────────────────────
  group('AppSegmentedControl', () {
    testWidgets('renders all segments', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppSegmentedControl<String>(
            value: 'a',
            segments: const [
              AppSegment(value: 'a', label: 'Alpha'),
              AppSegment(value: 'b', label: 'Beta'),
            ],
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('Alpha'), findsOneWidget);
      expect(find.text('Beta'), findsOneWidget);
    });

    testWidgets('calls onChanged', (tester) async {
      String? selected;
      await tester.pumpWidget(
        wrapWithTheme(
          AppSegmentedControl<String>(
            value: 'a',
            segments: const [
              AppSegment(value: 'a', label: 'A'),
              AppSegment(value: 'b', label: 'B'),
            ],
            onChanged: (v) => selected = v,
          ),
        ),
      );
      await tester.tap(find.text('B'));
      expect(selected, 'b');
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          AppSegmentedControl<String>(
            value: 'x',
            segments: const [
              AppSegment(value: 'x', label: 'X'),
              AppSegment(value: 'y', label: 'Y'),
            ],
            onChanged: (_) {},
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── AppTooltip ───────────────────────────────────────────────────
  group('AppTooltip', () {
    testWidgets('renders child', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppTooltip(message: 'Help text', child: Icon(Icons.help)),
        ),
      );
      expect(find.byIcon(Icons.help), findsOneWidget);
    });
  });

  // ─── AppSlider ────────────────────────────────────────────────────
  group('AppSlider', () {
    testWidgets('renders label and value', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          AppSlider(
            value: 50,
            min: 0,
            max: 100,
            label: 'Volume',
            showValue: true,
            onChanged: (_) {},
          ),
        ),
      );
      expect(find.text('Volume'), findsOneWidget);
      expect(find.text('50'), findsOneWidget);
    });

    testWidgets('renders slider widget', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(AppSlider(value: 0.5, onChanged: (_) {})),
      );
      expect(find.byType(Slider), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(AppSlider(value: 0.5, onChanged: (_) {})),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
