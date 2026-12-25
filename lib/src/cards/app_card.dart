import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed card component with proper hover / splash support on web.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final bool showBorder;
  final bool showShadow;
  final String? semanticLabel;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.backgroundColor,
    this.showBorder = true,
    this.showShadow = false,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    final borderRadius = BorderRadius.circular(radius.lg);
    final bgColor = backgroundColor ?? colors.cardBackground;
    final content = Padding(
      padding: padding ?? EdgeInsets.all(spacing.lg),
      child: child,
    );

    Widget card;

    if (onTap != null) {
      card = Container(
        margin: margin,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          border: showBorder
              ? Border.all(color: colors.border.withValues(alpha: 0.5))
              : null,
          boxShadow: showShadow ? [theme.shadows.sm] : null,
        ),
        child: Material(
          color: bgColor,
          borderRadius: borderRadius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            borderRadius: borderRadius,
            hoverColor: colors.primary.withValues(alpha: 0.04),
            splashColor: colors.primary.withValues(alpha: 0.08),
            child: content,
          ),
        ),
      );
    } else {
      card = Container(
        margin: margin,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: borderRadius,
          border: showBorder
              ? Border.all(color: colors.border.withValues(alpha: 0.5))
              : null,
          boxShadow: showShadow ? [theme.shadows.sm] : null,
        ),
        child: content,
      );
    }

    if (semanticLabel != null) {
      return Semantics(
        label: semanticLabel,
        button: onTap != null,
        child: card,
      );
    }
    return card;
  }
}
