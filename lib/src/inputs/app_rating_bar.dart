import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed star rating bar for display and input.
///
/// ```dart
/// // Read-only display
/// AppRatingBar(value: 4.5)
///
/// // Interactive input
/// AppRatingBar(
///   value: _rating,
///   onChanged: (v) => setState(() => _rating = v),
/// )
/// ```
class AppRatingBar extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final int maxRating;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;
  final IconData activeIcon;
  final IconData inactiveIcon;
  final IconData? halfIcon;
  final bool allowHalf;
  final String? semanticLabel;

  const AppRatingBar({
    super.key,
    required this.value,
    this.onChanged,
    this.maxRating = 5,
    this.size = 24,
    this.activeColor,
    this.inactiveColor,
    this.activeIcon = Icons.star_rounded,
    this.inactiveIcon = Icons.star_outline_rounded,
    this.halfIcon = Icons.star_half_rounded,
    this.allowHalf = true,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final active = activeColor ?? theme.colors.warning;
    final inactive = inactiveColor ?? theme.colors.disabled;

    return Semantics(
      label: semanticLabel ?? '$value out of $maxRating stars',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(maxRating, (index) {
          final starValue = index + 1;
          IconData icon;
          Color color;

          if (value >= starValue) {
            icon = activeIcon;
            color = active;
          } else if (allowHalf &&
              value >= starValue - 0.5 &&
              halfIcon != null) {
            icon = halfIcon!;
            color = active;
          } else {
            icon = inactiveIcon;
            color = inactive;
          }

          return GestureDetector(
            onTap: onChanged != null
                ? () => onChanged!(starValue.toDouble())
                : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Icon(icon, size: size, color: color),
            ),
          );
        }),
      ),
    );
  }
}
