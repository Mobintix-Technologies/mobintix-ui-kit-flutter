import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Themed horizontal divider.
class AppDivider extends StatelessWidget {
  final double? thickness;
  final double? indent;
  final double? endIndent;
  final Color? color;

  const AppDivider({
    super.key,
    this.thickness,
    this.indent,
    this.endIndent,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Divider(
      thickness: thickness ?? 1,
      indent: indent ?? 0,
      endIndent: endIndent ?? 0,
      color: color ?? theme.colors.divider,
    );
  }
}

/// Themed vertical divider.
class AppVerticalDivider extends StatelessWidget {
  final double? thickness;
  final double? width;
  final double? indent;
  final double? endIndent;
  final Color? color;

  const AppVerticalDivider({
    super.key,
    this.thickness,
    this.width,
    this.indent,
    this.endIndent,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return VerticalDivider(
      thickness: thickness ?? 1,
      width: width ?? theme.spacing.md,
      indent: indent ?? 0,
      endIndent: endIndent ?? 0,
      color: color ?? theme.colors.divider,
    );
  }
}

/// Divider with text in the middle
class DividerWithText extends StatelessWidget {
  final String text;
  final Color? color;

  const DividerWithText({
    super.key,
    required this.text,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final dividerColor = color ?? theme.colors.divider;

    return Row(
      children: [
        Expanded(child: AppDivider(color: dividerColor)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: theme.spacing.md),
          child: Text(
            text,
            style: TextStyle(
              fontFamily: theme.typography.fontFamily,
              fontSize: theme.typography.labelMedium,
              color: theme.colors.textSecondary,
            ),
          ),
        ),
        Expanded(child: AppDivider(color: dividerColor)),
      ],
    );
  }
}
