import 'package:material_ui/material_ui.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Button variants
enum AppButtonVariant { primary, secondary, outline, ghost, danger }

/// Button sizes
enum AppButtonSize { small, medium, large }

/// Main button component for the application.
///
/// Supports two modes:
/// - **Text mode:** pass [text] with optional [leadingIcon] / [trailingIcon].
/// - **Custom mode:** pass [child] for full control over button content.
///
/// Always use this instead of raw ElevatedButton/TextButton.
class AppButton extends StatelessWidget {
  final String? text;
  final Widget? child;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final String? semanticLabel;

  const AppButton({
    super.key,
    this.text,
    this.child,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
    this.semanticLabel,
  }) : assert(text != null || child != null, 'Provide either text or child');

  const AppButton.primary({
    super.key,
    this.text,
    this.child,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
    this.semanticLabel,
  }) : variant = AppButtonVariant.primary,
       assert(text != null || child != null, 'Provide either text or child');

  const AppButton.secondary({
    super.key,
    this.text,
    this.child,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
    this.semanticLabel,
  }) : variant = AppButtonVariant.secondary,
       assert(text != null || child != null, 'Provide either text or child');

  const AppButton.outline({
    super.key,
    this.text,
    this.child,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
    this.semanticLabel,
  }) : variant = AppButtonVariant.outline,
       assert(text != null || child != null, 'Provide either text or child');

  const AppButton.ghost({
    super.key,
    this.text,
    this.child,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
    this.semanticLabel,
  }) : variant = AppButtonVariant.ghost,
       assert(text != null || child != null, 'Provide either text or child');

  const AppButton.danger({
    super.key,
    this.text,
    this.child,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
    this.semanticLabel,
  }) : variant = AppButtonVariant.danger,
       assert(text != null || child != null, 'Provide either text or child');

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
    double iconSize;
    EdgeInsets padding;
    TextStyle textStyle;

    switch (size) {
      case AppButtonSize.small:
        height = sizing.buttonHeightSm;
        iconSize = sizing.iconXs;
        padding = EdgeInsets.symmetric(horizontal: spacing.md);
        textStyle = theme.typography.labelMediumStyle;
        break;
      case AppButtonSize.medium:
        height = sizing.buttonHeightMd;
        iconSize = sizing.iconSm;
        padding = EdgeInsets.symmetric(horizontal: spacing.lg);
        textStyle = theme.typography.labelLargeStyle;
        break;
      case AppButtonSize.large:
        height = sizing.buttonHeightLg;
        iconSize = sizing.iconSm;
        padding = EdgeInsets.symmetric(horizontal: spacing.xl);
        textStyle = theme.typography.titleSmallStyle;
        break;
    }

    final resolvedForeground = onPressed == null || isLoading
        ? colors.textSecondary
        : foregroundColor;

    final buttonStyle = ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.disabled;
        }
        return backgroundColor;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.textSecondary;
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

    Widget content;
    if (isLoading) {
      content = SizedBox(
        width: iconSize,
        height: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation(foregroundColor),
        ),
      );
    } else if (child != null) {
      content = child!;
    } else {
      final List<Widget> children = [];

      if (leadingIcon != null) {
        children.add(
          Icon(leadingIcon, size: iconSize, color: resolvedForeground),
        );
        children.add(SizedBox(width: spacing.sm));
      }

      children.add(
        Text(
          text!,
          style: textStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: resolvedForeground,
          ),
        ),
      );

      if (trailingIcon != null) {
        children.add(SizedBox(width: spacing.sm));
        children.add(
          Icon(trailingIcon, size: iconSize, color: resolvedForeground),
        );
      }

      content = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      );
    }

    Widget button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: buttonStyle,
      child: content,
    );

    if (isFullWidth) {
      button = ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.maxContentWidth(context),
        ),
        child: SizedBox(width: double.infinity, child: button),
      );
    }

    final label = semanticLabel ?? text;

    return Semantics(
      button: true,
      enabled: onPressed != null && !isLoading,
      label: isLoading && label != null ? '$label, loading' : label,
      child: button,
    );
  }
}
