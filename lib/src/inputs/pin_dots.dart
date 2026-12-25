import 'package:material_ui/material_ui.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

enum PinDotShape { circle, roundedRect, underline }

class PinDots extends StatelessWidget {
  final int length;
  final int filledCount;
  final bool hasError;
  final PinDotShape shape;
  final String? label;

  const PinDots({
    super.key,
    required this.length,
    this.filledCount = 0,
    this.hasError = false,
    this.shape = PinDotShape.circle,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final radius = context.appTheme.radius;

    final accentColor = hasError ? colors.error : colors.primary;

    return Semantics(
      label: label ?? 'PIN entry, $filledCount of $length digits entered',
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: List.generate(length, (i) {
            final filled = i < filledCount;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.sm),
              child: _buildCell(
                context,
                filled: filled,
                accent: accentColor,
                radius: radius.md,
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildCell(
    BuildContext context, {
    required bool filled,
    required Color accent,
    required double radius,
  }) {
    switch (shape) {
      case PinDotShape.circle:
        return _circleDot(context, filled: filled, accent: accent);
      case PinDotShape.roundedRect:
        return _rectBox(
          context,
          filled: filled,
          accent: accent,
          radius: radius,
        );
      case PinDotShape.underline:
        return _underlineCell(context, filled: filled, accent: accent);
    }
  }

  Widget _circleDot(
    BuildContext context, {
    required bool filled,
    required Color accent,
  }) {
    final dotSize = Responsive.value<double>(
      context,
      xs: 20.0,
      md: 24.0,
      lg: 28.0,
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: dotSize,
      height: dotSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? accent : Colors.transparent,
        border: Border.all(color: accent, width: 2),
      ),
    );
  }

  Widget _rectBox(
    BuildContext context, {
    required bool filled,
    required Color accent,
    required double radius,
  }) {
    final colors = context.appColors;
    final sizing = context.appTheme.sizing;

    final cellSize = Responsive.value<double>(
      context,
      xs: sizing.minTapTarget,
      md: sizing.minTapTarget + 4,
      lg: sizing.minTapTarget + 8,
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: cellSize,
      height: cellSize + 8,
      decoration: BoxDecoration(
        color: colors.inputBackground,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: filled ? accent : colors.border,
          width: filled ? 2 : 1,
        ),
      ),
      alignment: Alignment.center,
      child: filled
          ? Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.textPrimary,
              ),
            )
          : null,
    );
  }

  Widget _underlineCell(
    BuildContext context, {
    required bool filled,
    required Color accent,
  }) {
    final colors = context.appColors;

    final cellWidth = Responsive.value<double>(
      context,
      xs: 36.0,
      md: 40.0,
      lg: 48.0,
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: cellWidth,
      height: 40,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: filled ? accent : colors.border,
            width: filled ? 2.5 : 1.5,
          ),
        ),
      ),
      alignment: Alignment.center,
      child: filled
          ? Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.textPrimary,
              ),
            )
          : null,
    );
  }
}
