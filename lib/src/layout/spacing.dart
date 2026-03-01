import 'package:flutter/material.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Vertical spacing widget.
class VSpace extends StatelessWidget {
  final double? height;
  final String? size;

  /// Create vertical space with explicit height.
  const VSpace(this.height, {super.key}) : size = null;

  const VSpace.xxs({super.key})
      : height = null,
        size = 'xxs';

  const VSpace.xs({super.key})
      : height = null,
        size = 'xs';

  const VSpace.sm({super.key})
      : height = null,
        size = 'sm';

  const VSpace.md({super.key})
      : height = null,
        size = 'md';

  const VSpace.lg({super.key})
      : height = null,
        size = 'lg';

  const VSpace.xl({super.key})
      : height = null,
        size = 'xl';

  const VSpace.xxl({super.key})
      : height = null,
        size = 'xxl';

  @override
  Widget build(BuildContext context) {
    double actualHeight = height ?? 0;

    if (size != null) {
      final spacing = context.appSpacing;
      actualHeight = spacing.byName(size!);
    }

    return SizedBox(height: actualHeight);
  }
}

/// Horizontal spacing widget.
class HSpace extends StatelessWidget {
  final double? width;
  final String? size;

  /// Create horizontal space with explicit width.
  const HSpace(this.width, {super.key}) : size = null;

  const HSpace.xxs({super.key})
      : width = null,
        size = 'xxs';

  const HSpace.xs({super.key})
      : width = null,
        size = 'xs';

  const HSpace.sm({super.key})
      : width = null,
        size = 'sm';

  const HSpace.md({super.key})
      : width = null,
        size = 'md';

  const HSpace.lg({super.key})
      : width = null,
        size = 'lg';

  const HSpace.xl({super.key})
      : width = null,
        size = 'xl';

  const HSpace.xxl({super.key})
      : width = null,
        size = 'xxl';

  @override
  Widget build(BuildContext context) {
    double actualWidth = width ?? 0;

    if (size != null) {
      final spacing = context.appSpacing;
      actualWidth = spacing.byName(size!);
    }

    return SizedBox(width: actualWidth);
  }
}

/// Safe area wrapper with consistent horizontal padding.
class SafeContent extends StatelessWidget {
  final Widget child;
  final bool top;
  final bool bottom;
  final bool left;
  final bool right;

  const SafeContent({
    super.key,
    required this.child,
    this.top = true,
    this.bottom = true,
    this.left = true,
    this.right = true,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    final horizontalPadding = Responsive.value<double>(
      context,
      xs: spacing.lg,
      md: spacing.xl,
      lg: spacing.xxl,
    );

    return SafeArea(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: Responsive.maxContentWidth(context),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: child,
          ),
        ),
      ),
    );
  }
}
