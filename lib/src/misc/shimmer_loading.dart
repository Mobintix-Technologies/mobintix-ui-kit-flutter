import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Shimmer loading placeholder.
///
/// Automatically disables animation when the platform requests reduced motion.
class ShimmerLoading extends StatelessWidget {
  final Widget child;
  final bool isLoading;

  const ShimmerLoading({
    super.key,
    required this.child,
    this.isLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return child;

    final theme = context.appTheme;

    if (Responsive.shouldReduceMotion(context)) {
      return Opacity(opacity: 0.5, child: child);
    }

    return Shimmer.fromColors(
      baseColor: theme.colors.inputBackground,
      highlightColor: theme.colors.surface,
      child: child,
    );
  }
}

/// Shimmer placeholder box.
class ShimmerBox extends StatelessWidget {
  final double? width;
  final double? height;
  final double? borderRadius;

  const ShimmerBox({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Container(
      width: width ?? double.infinity,
      height: height ?? theme.spacing.lg,
      decoration: BoxDecoration(
        color: theme.colors.inputBackground,
        borderRadius: BorderRadius.circular(borderRadius ?? theme.radius.sm),
      ),
    );
  }
}

/// Shimmer placeholder for text lines.
class ShimmerText extends StatelessWidget {
  final int lines;
  final double? lastLineWidth;

  const ShimmerText({
    super.key,
    this.lines = 3,
    this.lastLineWidth = 0.7,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return ShimmerLoading(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(lines, (index) {
          final isLast = index == lines - 1;
          return Padding(
            padding: EdgeInsets.only(
              bottom: isLast ? 0 : theme.spacing.sm,
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor:
                  isLast && lastLineWidth != null ? lastLineWidth : 1.0,
              child: ShimmerBox(height: theme.spacing.md),
            ),
          );
        }),
      ),
    );
  }
}

/// Shimmer placeholder for list items.
class ShimmerListItem extends StatelessWidget {
  final bool showAvatar;
  final bool showSubtitle;

  const ShimmerListItem({
    super.key,
    this.showAvatar = true,
    this.showSubtitle = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final spacing = theme.spacing;

    return ShimmerLoading(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: spacing.sm),
        child: Row(
          children: [
            if (showAvatar) ...[
              ShimmerBox(
                width: spacing.xxl + spacing.sm,
                height: spacing.xxl + spacing.sm,
                borderRadius: theme.radius.full,
              ),
              SizedBox(width: spacing.md),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.6,
                    child: ShimmerBox(height: spacing.lg),
                  ),
                  if (showSubtitle) ...[
                    SizedBox(height: spacing.xs),
                    FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: 0.4,
                      child: ShimmerBox(height: spacing.md),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shimmer placeholder for cards.
class ShimmerCard extends StatelessWidget {
  final double? height;

  const ShimmerCard({
    super.key,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return ShimmerLoading(
      child: Container(
        height: height ?? 120,
        padding: EdgeInsets.all(theme.spacing.lg),
        decoration: BoxDecoration(
          color: theme.colors.cardBackground,
          borderRadius: BorderRadius.circular(theme.radius.lg),
          border: Border.all(color: theme.colors.border.withValues(alpha: 0.5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.35,
              child: ShimmerBox(height: theme.spacing.xl - theme.spacing.xs),
            ),
            SizedBox(height: theme.spacing.md),
            const Expanded(
              child: ShimmerText(lines: 2),
            ),
          ],
        ),
      ),
    );
  }
}
