import 'package:material_ui/material_ui.dart';

/// Five-tier breakpoint system.
enum ScreenSize { xs, sm, md, lg, xl }

/// Lightweight responsive utilities using [MediaQuery.sizeOf].
///
/// Breakpoints (logical pixels):
/// - xs:  < 480
/// - sm:  480–767
/// - md:  768–1023
/// - lg:  1024–1439
/// - xl:  >= 1440
class Responsive {
  Responsive._();

  static const double smBreakpoint = 480;
  static const double mdBreakpoint = 768;
  static const double lgBreakpoint = 1024;
  static const double xlBreakpoint = 1440;

  static ScreenSize screenSize(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < smBreakpoint) return ScreenSize.xs;
    if (width < mdBreakpoint) return ScreenSize.sm;
    if (width < lgBreakpoint) return ScreenSize.md;
    if (width < xlBreakpoint) return ScreenSize.lg;
    return ScreenSize.xl;
  }

  // ── Convenience booleans ─────────────────────────────────────────────

  static bool isMobile(BuildContext context) {
    final s = screenSize(context);
    return s == ScreenSize.xs || s == ScreenSize.sm;
  }

  static bool isTablet(BuildContext context) =>
      screenSize(context) == ScreenSize.md;

  static bool isDesktop(BuildContext context) {
    final s = screenSize(context);
    return s == ScreenSize.lg || s == ScreenSize.xl;
  }

  // ── Breakpoint-aware value picker ────────────────────────────────────

  /// Returns a value based on the current screen size.
  ///
  /// Falls back to the next smaller breakpoint when a value is not provided.
  static T value<T>(
    BuildContext context, {
    required T xs,
    T? sm,
    T? md,
    T? lg,
    T? xl,
  }) {
    switch (screenSize(context)) {
      case ScreenSize.xl:
        return xl ?? lg ?? md ?? sm ?? xs;
      case ScreenSize.lg:
        return lg ?? md ?? sm ?? xs;
      case ScreenSize.md:
        return md ?? sm ?? xs;
      case ScreenSize.sm:
        return sm ?? xs;
      case ScreenSize.xs:
        return xs;
    }
  }

  /// Maximum content width for the current breakpoint.
  static double maxContentWidth(BuildContext context) {
    return value<double>(
      context,
      xs: double.infinity,
      sm: double.infinity,
      md: 640,
      lg: 960,
      xl: 1200,
    );
  }

  // ── Accessibility helpers ────────────────────────────────────────────

  /// Whether the platform requests reduced motion.
  ///
  /// Honors both Android "Remove animations" ([MediaQueryData.disableAnimations])
  /// and iOS "Reduce Motion" ([MediaQueryData.reduceMotion]).
  static bool shouldReduceMotion(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.disableAnimations || mediaQuery.reduceMotion;
  }

  /// Current [TextScaler] from [MediaQuery].
  static TextScaler textScaler(BuildContext context) {
    return MediaQuery.textScalerOf(context);
  }
}

/// Widget that rebuilds with the current [ScreenSize].
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, ScreenSize screenSize) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return builder(context, Responsive.screenSize(context));
  }
}

/// Convenience extensions on [BuildContext].
extension ResponsiveContext on BuildContext {
  ScreenSize get screenSize => Responsive.screenSize(this);
  bool get isMobile => Responsive.isMobile(this);
  bool get isTablet => Responsive.isTablet(this);
  bool get isDesktop => Responsive.isDesktop(this);
  bool get shouldReduceMotion => Responsive.shouldReduceMotion(this);
  TextScaler get textScaler => Responsive.textScaler(this);
}
