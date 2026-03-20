import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// A single step definition for [AppStepper].
class AppStepItem {
  final String label;
  final IconData? icon;

  const AppStepItem({required this.label, this.icon});
}

/// Horizontal step progress indicator.
///
/// ```dart
/// AppStepper(
///   currentStep: 1,
///   steps: const [
///     AppStepItem(label: 'Details'),
///     AppStepItem(label: 'Payment'),
///     AppStepItem(label: 'Confirm'),
///   ],
/// )
/// ```
class AppStepper extends StatelessWidget {
  final int currentStep;
  final List<AppStepItem> steps;
  final String? semanticLabel;

  const AppStepper({
    super.key,
    required this.currentStep,
    required this.steps,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Semantics(
      label: semanticLabel ?? 'Step ${currentStep + 1} of ${steps.length}',
      child: Row(
        children: List.generate(steps.length * 2 - 1, (index) {
          if (index.isOdd) {
            final stepIndex = index ~/ 2;
            final completed = stepIndex < currentStep;
            return Expanded(
              child: Container(
                height: 2,
                color: completed ? colors.primary : colors.disabled,
              ),
            );
          }

          final stepIndex = index ~/ 2;
          final step = steps[stepIndex];
          final isCompleted = stepIndex < currentStep;
          final isCurrent = stepIndex == currentStep;

          return _StepDot(
            label: step.label,
            icon: step.icon,
            stepNumber: stepIndex + 1,
            isCompleted: isCompleted,
            isCurrent: isCurrent,
            colors: colors,
            typography: theme.typography,
            spacing: spacing,
          );
        }),
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  final String label;
  final IconData? icon;
  final int stepNumber;
  final bool isCompleted;
  final bool isCurrent;
  final dynamic colors;
  final dynamic typography;
  final dynamic spacing;

  const _StepDot({
    required this.label,
    this.icon,
    required this.stepNumber,
    required this.isCompleted,
    required this.isCurrent,
    required this.colors,
    required this.typography,
    required this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final c = theme.colors;
    final t = theme.typography;
    final s = theme.spacing;

    Color bgColor;
    Color fgColor;

    if (isCompleted) {
      bgColor = c.primary;
      fgColor = c.onPrimary;
    } else if (isCurrent) {
      bgColor = c.primary;
      fgColor = c.onPrimary;
    } else {
      bgColor = c.disabled;
      fgColor = c.textDisabled;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isCompleted
                ? Icon(Icons.check, size: 16, color: fgColor)
                : icon != null
                    ? Icon(icon, size: 16, color: fgColor)
                    : Text(
                        '$stepNumber',
                        style: t.labelMediumStyle.copyWith(
                          color: fgColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
          ),
        ),
        SizedBox(height: s.xs),
        Text(
          label,
          style: t.labelSmallStyle.copyWith(
            color: isCurrent || isCompleted ? c.textPrimary : c.textDisabled,
            fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
