import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

import '../helpers/test_helpers.dart';

void main() {
  Widget buildWithSize(Size size, Widget child) {
    return MediaQuery(
      data: MediaQueryData(size: size),
      child: wrapWithTheme(child),
    );
  }

  group('Responsive', () {
    testWidgets('xs for narrow screens', (tester) async {
      late ScreenSize captured;
      await tester.pumpWidget(
        buildWithSize(
          const Size(320, 640),
          Builder(
            builder: (context) {
              captured = Responsive.screenSize(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(captured, ScreenSize.xs);
    });

    testWidgets('sm for medium-small screens', (tester) async {
      late ScreenSize captured;
      await tester.pumpWidget(
        buildWithSize(
          const Size(500, 800),
          Builder(
            builder: (context) {
              captured = Responsive.screenSize(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(captured, ScreenSize.sm);
    });

    testWidgets('md for tablet screens', (tester) async {
      late ScreenSize captured;
      await tester.pumpWidget(
        buildWithSize(
          const Size(800, 1024),
          Builder(
            builder: (context) {
              captured = Responsive.screenSize(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(captured, ScreenSize.md);
    });

    testWidgets('lg for desktop screens', (tester) async {
      late ScreenSize captured;
      await tester.pumpWidget(
        buildWithSize(
          const Size(1200, 900),
          Builder(
            builder: (context) {
              captured = Responsive.screenSize(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(captured, ScreenSize.lg);
    });

    testWidgets('xl for wide screens', (tester) async {
      late ScreenSize captured;
      await tester.pumpWidget(
        buildWithSize(
          const Size(1600, 900),
          Builder(
            builder: (context) {
              captured = Responsive.screenSize(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(captured, ScreenSize.xl);
    });

    testWidgets('value() returns correct fallback', (tester) async {
      late int result;
      await tester.pumpWidget(
        buildWithSize(
          const Size(1200, 900),
          Builder(
            builder: (context) {
              result = Responsive.value<int>(context, xs: 1, md: 2);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, 2);
    });

    testWidgets('isMobile true for xs', (tester) async {
      late bool result;
      await tester.pumpWidget(
        buildWithSize(
          const Size(320, 640),
          Builder(
            builder: (context) {
              result = Responsive.isMobile(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, isTrue);
    });

    testWidgets('isDesktop true for xl', (tester) async {
      late bool result;
      await tester.pumpWidget(
        buildWithSize(
          const Size(1600, 900),
          Builder(
            builder: (context) {
              result = Responsive.isDesktop(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, isTrue);
    });
  });

  group('ResponsiveBuilder', () {
    testWidgets('provides screen size to builder', (tester) async {
      late ScreenSize captured;
      await tester.pumpWidget(
        buildWithSize(
          const Size(320, 640),
          ResponsiveBuilder(
            builder: (context, size) {
              captured = size;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(captured, ScreenSize.xs);
    });
  });

  group('shouldReduceMotion', () {
    testWidgets('is true when disableAnimations is set', (tester) async {
      late bool result;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: wrapWithTheme(
            Builder(
              builder: (context) {
                result = Responsive.shouldReduceMotion(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      expect(result, isTrue);
    });

    testWidgets('is true when reduceMotion is set', (tester) async {
      late bool result;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(reduceMotion: true),
          child: wrapWithTheme(
            Builder(
              builder: (context) {
                result = Responsive.shouldReduceMotion(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      expect(result, isTrue);
    });
  });
}
