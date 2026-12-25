import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Animated number counter that smoothly transitions between values.
///
/// ```dart
/// AnimatedCounter(
///   value: _cartCount,
///   style: context.titleLargeStyle,
///   prefix: '\$',
/// )
/// ```
class AnimatedCounter extends StatelessWidget {
  final num value;
  final TextStyle? style;
  final String? prefix;
  final String? suffix;
  final Duration? duration;
  final int decimalPlaces;
  final Curve curve;

  const AnimatedCounter({
    super.key,
    required this.value,
    this.style,
    this.prefix,
    this.suffix,
    this.duration,
    this.decimalPlaces = 0,
    this.curve = Curves.easeOut,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final dur = duration ?? theme.durations.normal;

    return TweenAnimationBuilder<num>(
      tween: Tween<num>(end: value),
      duration: dur,
      curve: curve,
      builder: (context, animValue, _) {
        String formatted;
        if (decimalPlaces > 0) {
          formatted = animValue.toDouble().toStringAsFixed(decimalPlaces);
        } else {
          formatted = animValue.round().toString();
        }

        return Text(
          '${prefix ?? ''}$formatted${suffix ?? ''}',
          style:
              style ??
              theme.typography.titleLargeStyle.copyWith(
                color: theme.colors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
        );
      },
    );
  }
}
