import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Shape variant for skeleton placeholders.
enum AppSkeletonShape { rectangle, circle, roundedRect }

/// Flexible skeleton loading placeholder.
///
/// Use this to build custom skeleton layouts for any screen.
///
/// ```dart
/// Column(
///   children: [
///     AppSkeleton.circle(size: 48),
///     AppSkeleton(width: 200, height: 16),
///     AppSkeleton(width: 150, height: 12),
///     AppSkeleton.paragraph(lines: 3),
///   ],
/// )
/// ```
class AppSkeleton extends StatefulWidget {
  final double? width;
  final double height;
  final AppSkeletonShape shape;
  final double? borderRadius;

  const AppSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.shape = AppSkeletonShape.roundedRect,
    this.borderRadius,
  });

  const AppSkeleton.circle({
    super.key,
    double size = 48,
  })  : width = size,
        height = size,
        shape = AppSkeletonShape.circle,
        borderRadius = null;

  const AppSkeleton.rectangle({
    super.key,
    this.width,
    this.height = 16,
  })  : shape = AppSkeletonShape.rectangle,
        borderRadius = null;

  @override
  State<AppSkeleton> createState() => _AppSkeletonState();
}

class _AppSkeletonState extends State<AppSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final radius = theme.radius;

    BorderRadius? br;
    switch (widget.shape) {
      case AppSkeletonShape.circle:
        br = BorderRadius.circular(9999);
        break;
      case AppSkeletonShape.rectangle:
        br = null;
        break;
      case AppSkeletonShape.roundedRect:
        br = BorderRadius.circular(widget.borderRadius ?? radius.sm);
        break;
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: colors.disabled.withValues(alpha: _animation.value),
            borderRadius: br,
          ),
        );
      },
    );
  }
}

/// Pre-built paragraph skeleton with multiple lines.
///
/// ```dart
/// AppSkeletonParagraph(lines: 3)
/// ```
class AppSkeletonParagraph extends StatelessWidget {
  final int lines;
  final double lineHeight;
  final double lastLineWidthFactor;

  const AppSkeletonParagraph({
    super.key,
    this.lines = 3,
    this.lineHeight = 14,
    this.lastLineWidthFactor = 0.6,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(lines, (i) {
        final isLast = i == lines - 1;
        return Padding(
          padding: EdgeInsets.only(bottom: i < lines - 1 ? spacing.sm : 0),
          child: FractionallySizedBox(
            widthFactor: isLast ? lastLineWidthFactor : 1.0,
            alignment: Alignment.centerLeft,
            child: AppSkeleton(height: lineHeight),
          ),
        );
      }),
    );
  }
}
