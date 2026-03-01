import 'package:flutter/material.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Button variants
enum AppButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  danger,
}

/// Button sizes
enum AppButtonSize {
  small,
  medium,
  large,
}

/// Main button component for the application.
///
/// Always use this instead of raw ElevatedButton/TextButton.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
  });

  const AppButton.primary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
  }) : variant = AppButtonVariant.primary;

  const AppButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
  }) : variant = AppButtonVariant.secondary;

  const AppButton.outline({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
  }) : variant = AppButtonVariant.outline;

  const AppButton.ghost({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
  }) : variant = AppButtonVariant.ghost;

  const AppButton.danger({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
  }) : variant = AppButtonVariant.danger;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;
    final sizing = theme.sizing;

    Color backgroundColor;
    Color foregroundColor;
    Color? borderColor;

    switch (variant) {
      case AppButtonVariant.primary:
        backgroundColor = colors.primary;
        foregroundColor = colors.onPrimary;
        borderColor = null;
        break;
      case AppButtonVariant.secondary:
        backgroundColor = colors.secondary;
        foregroundColor = colors.onSecondary;
        borderColor = null;
        break;
      case AppButtonVariant.outline:
        backgroundColor = Colors.transparent;
        foregroundColor = colors.primary;
        borderColor = colors.primary;
        break;
      case AppButtonVariant.ghost:
        backgroundColor = Colors.transparent;
        foregroundColor = colors.primary;
        borderColor = null;
        break;
      case AppButtonVariant.danger:
        backgroundColor = colors.error;
        foregroundColor = colors.onError;
        borderColor = null;
        break;
    }

    double height;
    double fontSize;
    double iconSize;
    EdgeInsets padding;

    switch (size) {
      case AppButtonSize.small:
        height = sizing.buttonHeightSm;
        fontSize = theme.typography.labelMedium;
        iconSize = sizing.iconXs;
        padding = EdgeInsets.symmetric(horizontal: spacing.md);
        break;
      case AppButtonSize.medium:
        height = sizing.buttonHeightMd;
        fontSize = theme.typography.labelLarge;
        iconSize = sizing.iconSm;
        padding = EdgeInsets.symmetric(horizontal: spacing.lg);
        break;
      case AppButtonSize.large:
        height = sizing.buttonHeightLg;
        fontSize = theme.typography.titleSmall;
        iconSize = sizing.iconSm;
        padding = EdgeInsets.symmetric(horizontal: spacing.xl);
        break;
    }

    final buttonStyle = ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.disabled;
        }
        return backgroundColor;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.textDisabled;
        }
        return foregroundColor;
      }),
      overlayColor: WidgetStateProperty.all(
        foregroundColor.withValues(alpha: 0.1),
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius.md),
          side: borderColor != null
              ? BorderSide(color: borderColor)
              : BorderSide.none,
        ),
      ),
      padding: WidgetStateProperty.all(padding),
      minimumSize: WidgetStateProperty.all(Size(sizing.minTapTarget, height)),
      elevation: WidgetStateProperty.all(0),
    );

    Widget child;
    if (isLoading) {
      child = SizedBox(
        width: iconSize,
        height: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation(foregroundColor),
        ),
      );
    } else {
      final List<Widget> children = [];

      if (leadingIcon != null) {
        children.add(Icon(leadingIcon, size: iconSize));
        children.add(SizedBox(width: spacing.sm));
      }

      children.add(Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          fontFamily: theme.typography.fontFamily,
        ),
      ));

      if (trailingIcon != null) {
        children.add(SizedBox(width: spacing.sm));
        children.add(Icon(trailingIcon, size: iconSize));
      }

      child = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      );
    }

    Widget button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: buttonStyle,
      child: child,
    );

    if (isFullWidth) {
      button = ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.maxContentWidth(context),
        ),
        child: SizedBox(
          width: double.infinity,
          child: button,
        ),
      );
    }

    return Semantics(
      button: true,
      enabled: onPressed != null && !isLoading,
      label: isLoading ? '$text, loading' : text,
      child: button,
    );
  }
}
