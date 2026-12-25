import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  // ─── AppRatingBar ─────────────────────────────────────────────────
  group('AppRatingBar', () {
    testWidgets('renders correct number of stars', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppRatingBar(value: 3, maxRating: 5)),
      );
      expect(find.byType(Icon), findsNWidgets(5));
    });

    testWidgets('calls onChanged on tap', (tester) async {
      double? result;
      await tester.pumpWidget(
        wrapWithTheme(AppRatingBar(value: 2, onChanged: (v) => result = v)),
      );
      await tester.tap(find.byType(Icon).at(3));
      expect(result, 4.0);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(const AppRatingBar(value: 4.5)),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── AppSkeleton ──────────────────────────────────────────────────
  group('AppSkeleton', () {
    testWidgets('renders rectangle', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppSkeleton(width: 100, height: 16)),
      );
      expect(find.byType(AppSkeleton), findsOneWidget);
    });

    testWidgets('renders circle', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppSkeleton.circle(size: 48)),
      );
      expect(find.byType(AppSkeleton), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(wrapWithDarkTheme(const AppSkeleton(height: 20)));
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull);
    });
  });

  group('AppSkeletonParagraph', () {
    testWidgets('renders correct number of lines', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppSkeletonParagraph(lines: 4)),
      );
      expect(find.byType(AppSkeleton), findsNWidgets(4));
    });
  });

  // ─── AnimatedCounter ──────────────────────────────────────────────
  group('AnimatedCounter', () {
    testWidgets('renders initial value', (tester) async {
      await tester.pumpWidget(wrapWithTheme(const AnimatedCounter(value: 42)));
      await tester.pumpAndSettle();
      expect(find.text('42'), findsOneWidget);
    });

    testWidgets('renders with prefix and suffix', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AnimatedCounter(value: 100, prefix: '\$', suffix: '+'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('\$100+'), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(const AnimatedCounter(value: 10)),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  // ─── AppStatusIndicator ───────────────────────────────────────────
  group('AppStatusIndicator', () {
    testWidgets('renders dot for each status', (tester) async {
      for (final s in AppStatus.values) {
        await tester.pumpWidget(wrapWithTheme(AppStatusIndicator(status: s)));
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('shows label when showLabel is true', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppStatusIndicator(status: AppStatus.online, showLabel: true),
        ),
      );
      expect(find.text('Online'), findsOneWidget);
    });

    testWidgets('renders custom color and label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppStatusIndicator.custom(
            customColor: Colors.purple,
            customLabel: 'In call',
          ),
        ),
      );
      expect(find.text('In call'), findsOneWidget);
    });
  });

  // ─── ResponsiveGrid ──────────────────────────────────────────────
  group('ResponsiveGrid', () {
    testWidgets('renders children', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          ResponsiveGrid(
            xsColumns: 2,
            childAspectRatio: 2,
            children: List.generate(4, (i) => Text('Item $i')),
          ),
        ),
      );
      expect(find.text('Item 0'), findsOneWidget);
      expect(find.text('Item 3'), findsOneWidget);
    });
  });

  // ─── AppClipboardCopy ─────────────────────────────────────────────
  group('AppClipboardCopy', () {
    testWidgets('renders text and label', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppClipboardCopy(text: 'ABC-123', label: 'Code')),
      );
      expect(find.text('ABC-123'), findsOneWidget);
      expect(find.text('Code'), findsOneWidget);
    });

    testWidgets('shows copy icon', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppClipboardCopy(text: 'xyz')),
      );
      expect(find.byIcon(Icons.copy_outlined), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(const AppClipboardCopy(text: 'dark')),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── GradientContainer ────────────────────────────────────────────
  group('GradientContainer', () {
    testWidgets('renders child', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const GradientContainer(child: Text('Hello'))),
      );
      expect(find.text('Hello'), findsOneWidget);
    });

    testWidgets('renders with custom colors', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const GradientContainer(
            colors: [Colors.purple, Colors.blue],
            child: Text('Custom'),
          ),
        ),
      );
      expect(find.text('Custom'), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(const GradientContainer(child: Text('Dark'))),
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── AppCountdownTimer ────────────────────────────────────────────
  group('AppCountdownTimer', () {
    testWidgets('renders initial time', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const AppCountdownTimer(duration: Duration(minutes: 2, seconds: 30)),
        ),
      );
      expect(find.text('02:30'), findsOneWidget);
    });

    testWidgets('counts down after 1 second', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const AppCountdownTimer(duration: Duration(seconds: 10))),
      );
      expect(find.text('00:10'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('00:09'), findsOneWidget);
    });

    testWidgets('renders in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapWithDarkTheme(
          const AppCountdownTimer(duration: Duration(seconds: 5)),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
