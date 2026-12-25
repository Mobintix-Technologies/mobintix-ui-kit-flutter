import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed gradient container for hero sections, card headers, and backgrounds.
///
/// By default uses the primary gradient from the theme. Pass custom colors
/// to override.
///
/// ```dart
/// GradientContainer(
///   child: Text('Welcome'),
///   padding: EdgeInsets.all(24),
/// )
///
/// GradientContainer(
///   colors: [Colors.purple, Colors.blue],
///   borderRadius: BorderRadius.circular(16),
///   child: myWidget,
/// )
/// ```
class GradientContainer extends StatelessWidget {
  final Widget child;
  final List<Color>? colors;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final BoxConstraints? constraints;
  final String? semanticLabel;

  const GradientContainer({
    super.key,
    required this.child,
    this.colors,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
    this.borderRadius,
    this.padding,
    this.width,
    this.height,
    this.constraints,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final c = theme.colors;
    final radius = theme.radius;

    final gradientColors = colors ?? [c.primary, c.primaryDark];

    return Semantics(
      label: semanticLabel,
      child: Container(
        width: width,
        height: height,
        constraints: constraints,
        padding: padding,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: begin,
            end: end,
          ),
          borderRadius: borderRadius ?? BorderRadius.circular(radius.lg),
        ),
        child: child,
      ),
    );
  }
}
