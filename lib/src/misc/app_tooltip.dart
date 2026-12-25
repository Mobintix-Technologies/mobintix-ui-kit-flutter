import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed tooltip that reads styling from [AppThemeScope].
///
/// ```dart
/// AppTooltip(
///   message: 'Copy to clipboard',
///   child: IconButton(icon: Icon(Icons.copy), onPressed: _copy),
/// )
/// ```
class AppTooltip extends StatelessWidget {
  final String message;
  final Widget child;
  final bool preferBelow;
  final String? semanticLabel;

  const AppTooltip({
    super.key,
    required this.message,
    required this.child,
    this.preferBelow = true,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final radius = theme.radius;
    final spacing = theme.spacing;

    return Semantics(
      label: semanticLabel,
      child: Tooltip(
        message: message,
        preferBelow: preferBelow,
        decoration: BoxDecoration(
          color: colors.onSurface.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(radius.sm),
        ),
        textStyle: theme.typography.bodySmallStyle.copyWith(
          color: colors.surface,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: spacing.sm,
          vertical: spacing.xs,
        ),
        child: child,
      ),
    );
  }
}
