import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Themed icon button component.
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double? size;
  final Color? color;
  final Color? backgroundColor;
  final String? tooltip;
  final bool isLoading;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size,
    this.color,
    this.backgroundColor,
    this.tooltip,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final sizing = theme.sizing;
    final iconSize = size ?? sizing.iconMd;

    Widget child;
    if (isLoading) {
      child = SizedBox(
        width: iconSize * 0.8,
        height: iconSize * 0.8,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation(color ?? colors.primary),
        ),
      );
    } else {
      child = Icon(
        icon,
        size: iconSize,
        color: color ?? colors.textPrimary,
      );
    }

    return Semantics(
      button: true,
      enabled: onPressed != null && !isLoading,
      label: tooltip ?? icon.toString(),
      child: IconButton(
        icon: child,
        onPressed: isLoading ? null : onPressed,
        tooltip: tooltip,
        constraints: BoxConstraints(
          minWidth: sizing.minTapTarget,
          minHeight: sizing.minTapTarget,
        ),
        style: backgroundColor != null
            ? IconButton.styleFrom(backgroundColor: backgroundColor)
            : null,
      ),
    );
  }
}
