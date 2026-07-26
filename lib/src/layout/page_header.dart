import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';
import '../typography/app_text.dart';
import 'spacing.dart';

/// Centered page header with optional icon, title, and subtitle.
///
/// Common for auth screens, onboarding, and empty states.
///
/// ```dart
/// PageHeader(
///   icon: Icons.lock_outline,
///   title: 'Sign in',
///   subtitle: 'Use your work email and password',
/// )
/// ```
class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    this.icon,
    this.leading,
    this.title,
    this.titleWidget,
    this.subtitle,
    this.subtitleWidget,
    this.iconSize = 56,
    this.iconColor,
    this.textAlign = TextAlign.center,
    this.spacingAfterIcon = const VSpace.sm(),
    this.spacingAfterTitle = const VSpace.xs(),
  });

  final IconData? icon;
  final Widget? leading;
  final String? title;
  final Widget? titleWidget;
  final String? subtitle;
  final Widget? subtitleWidget;
  final double iconSize;
  final Color? iconColor;
  final TextAlign textAlign;
  final Widget spacingAfterIcon;
  final Widget spacingAfterTitle;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final resolvedIconColor = iconColor ?? colors.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (leading != null)
          Center(child: leading!)
        else if (icon != null)
          Center(
            child: Icon(
              icon,
              size: iconSize,
              color: resolvedIconColor,
            ),
          ),
        if (leading != null || icon != null) spacingAfterIcon,
        if (titleWidget != null)
          titleWidget!
        else if (title != null)
          AppText.headlineSmall(
            title!,
            textAlign: textAlign,
          ),
        if (titleWidget != null || title != null) spacingAfterTitle,
        if (subtitleWidget != null)
          subtitleWidget!
        else if (subtitle != null)
          AppText.bodyMedium(
            subtitle!,
            textAlign: textAlign,
            color: colors.textSecondary,
          ),
      ],
    );
  }
}
