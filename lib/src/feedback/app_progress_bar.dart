import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed linear progress indicator (determinate and indeterminate).
///
/// ```dart
/// // Determinate
/// AppProgressBar(value: 0.65, label: 'Profile completion')
///
/// // Indeterminate
/// AppProgressBar(label: 'Loading...')
/// ```
class AppProgressBar extends StatelessWidget {
  /// Progress value between 0.0 and 1.0. Pass `null` for indeterminate.
  final double? value;
  final String? label;
  final bool showPercentage;
  final Color? color;
  final Color? backgroundColor;
  final double? height;
  final String? semanticLabel;

  const AppProgressBar({
    super.key,
    this.value,
    this.label,
    this.showPercentage = false,
    this.color,
    this.backgroundColor,
    this.height,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    final barHeight = height ?? spacing.xs;
    final barColor = color ?? colors.primary;
    final bgColor = backgroundColor ?? colors.disabled;

    final hasHeader = label != null || (showPercentage && value != null);

    return Semantics(
      label: semanticLabel ?? label,
      value: value != null ? '${(value! * 100).round()}%' : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasHeader) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (label != null)
                  Expanded(
                    child: Text(
                      label!,
                      style: theme.typography.labelMediumStyle.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                if (showPercentage && value != null)
                  Text(
                    '${(value! * 100).round()}%',
                    style: theme.typography.labelMediumStyle.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
            SizedBox(height: spacing.xs),
          ],
          ClipRRect(
            borderRadius: BorderRadius.circular(radius.full),
            child: SizedBox(
              height: barHeight,
              child: value != null
                  ? LinearProgressIndicator(
                      value: value,
                      color: barColor,
                      backgroundColor: bgColor,
                      minHeight: barHeight,
                    )
                  : LinearProgressIndicator(
                      color: barColor,
                      backgroundColor: bgColor,
                      minHeight: barHeight,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
