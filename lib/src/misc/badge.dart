import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/theme_scope.dart';

/// Badge variants
enum BadgeVariant {
  primary,
  secondary,
  success,
  warning,
  error,
  info,
  neutral,
}

/// Badge sizes
enum BadgeSize {
  small,
  medium,
  large,
}

/// Themed badge/tag component.
class AppBadge extends StatelessWidget {
  final String text;
  final BadgeVariant variant;
  final BadgeSize size;
  final IconData? icon;
  final bool outlined;

  const AppBadge({
    super.key,
    required this.text,
    this.variant = BadgeVariant.primary,
    this.size = BadgeSize.medium,
    this.icon,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;
    final sizing = theme.sizing;

    Color backgroundColor;
    Color textColor;

    switch (variant) {
      case BadgeVariant.primary:
        backgroundColor = outlined ? Colors.transparent : colors.primary;
        textColor = outlined ? colors.primary : colors.onPrimary;
        break;
      case BadgeVariant.secondary:
        backgroundColor = outlined ? Colors.transparent : colors.secondary;
        textColor = outlined ? colors.secondary : colors.onSecondary;
        break;
      case BadgeVariant.success:
        backgroundColor = outlined ? Colors.transparent : colors.success;
        textColor = outlined ? colors.success : colors.onSuccess;
        break;
      case BadgeVariant.warning:
        backgroundColor = outlined ? Colors.transparent : colors.warning;
        textColor = outlined ? colors.warning : colors.onWarning;
        break;
      case BadgeVariant.error:
        backgroundColor = outlined ? Colors.transparent : colors.error;
        textColor = outlined ? colors.error : colors.onError;
        break;
      case BadgeVariant.info:
        backgroundColor = outlined ? Colors.transparent : colors.info;
        textColor = outlined ? colors.info : colors.onInfo;
        break;
      case BadgeVariant.neutral:
        backgroundColor =
            outlined ? Colors.transparent : colors.inputBackground;
        textColor = colors.textSecondary;
        break;
    }

    if (!outlined) {
      backgroundColor = backgroundColor.withValues(alpha: 0.15);
      textColor = _getDarkerVariant(variant, colors);
    }

    double fontSize;
    double paddingH;
    double paddingV;
    double iconSize;

    switch (size) {
      case BadgeSize.small:
        fontSize = theme.typography.labelSmall;
        paddingH = spacing.xs;
        paddingV = spacing.xxs;
        iconSize = sizing.iconXs - 4;
        break;
      case BadgeSize.medium:
        fontSize = theme.typography.labelMedium;
        paddingH = spacing.sm;
        paddingV = spacing.xs;
        iconSize = sizing.iconXs - 2;
        break;
      case BadgeSize.large:
        fontSize = theme.typography.labelLarge;
        paddingH = spacing.md;
        paddingV = spacing.sm;
        iconSize = sizing.iconXs;
        break;
    }

    return Semantics(
      label: text,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: paddingH, vertical: paddingV),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(radius.full),
          border: outlined ? Border.all(color: textColor) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: iconSize, color: textColor),
              SizedBox(width: spacing.xs),
            ],
            Text(
              text,
              style: TextStyle(
                fontFamily: theme.typography.fontFamily,
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getDarkerVariant(BadgeVariant variant, AppColors colors) {
    switch (variant) {
      case BadgeVariant.primary:
        return colors.primary;
      case BadgeVariant.secondary:
        return colors.secondary;
      case BadgeVariant.success:
        return colors.success;
      case BadgeVariant.warning:
        return colors.warning;
      case BadgeVariant.error:
        return colors.error;
      case BadgeVariant.info:
        return colors.info;
      case BadgeVariant.neutral:
        return colors.textSecondary;
    }
  }
}

/// Notification badge (dot or count)
class NotificationBadge extends StatelessWidget {
  final Widget child;
  final int? count;
  final bool showDot;
  final Color? color;

  const NotificationBadge({
    super.key,
    required this.child,
    this.count,
    this.showDot = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final badgeColor = color ?? theme.colors.error;

    if (!showDot && (count == null || count! <= 0)) {
      return child;
    }

    return Semantics(
      label: count != null && count! > 0
          ? '${count! > 99 ? "99+" : count} notifications'
          : 'Has notification',
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          child,
          Positioned(
            right: -4,
            top: -4,
            child: Container(
              padding: showDot
                  ? const EdgeInsets.all(4)
                  : const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: badgeColor,
                borderRadius: BorderRadius.circular(theme.radius.full),
                border: Border.all(
                  color: theme.colors.surface,
                  width: 2,
                ),
              ),
              constraints: showDot
                  ? null
                  : const BoxConstraints(minWidth: 18, minHeight: 18),
              child: showDot
                  ? null
                  : Text(
                      count! > 99 ? '99+' : count.toString(),
                      style: TextStyle(
                        fontFamily: theme.typography.fontFamily,
                        fontSize: theme.typography.labelSmall,
                        fontWeight: FontWeight.w700,
                        color: theme.colors.onError,
                      ),
                      textAlign: TextAlign.center,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
