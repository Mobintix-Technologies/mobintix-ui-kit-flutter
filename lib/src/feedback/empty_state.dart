import 'package:flutter/material.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';
import '../buttons/app_button.dart';

/// Empty state widget for when there's no data to display.
class EmptyState extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    this.icon,
    required this.title,
    this.description,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final sizing = theme.sizing;

    final iconSize = Responsive.value<double>(
      context,
      xs: sizing.minTapTarget,
      md: sizing.minTapTarget + 8,
      lg: sizing.minTapTarget + 16,
    );

    return Semantics(
      label: '$title${description != null ? '. $description' : ''}',
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: sizing.dialogMaxWidth),
          child: Padding(
            padding: EdgeInsets.all(spacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null)
                  Container(
                    padding: EdgeInsets.all(spacing.lg),
                    decoration: BoxDecoration(
                      color: colors.inputBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: iconSize,
                      color: colors.textSecondary,
                    ),
                  ),
                SizedBox(height: spacing.lg),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: theme.typography.titleMedium,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (description != null) ...[
                  SizedBox(height: spacing.sm),
                  Text(
                    description!,
                    style: TextStyle(
                      fontSize: theme.typography.bodyMedium,
                      color: colors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                if (actionLabel != null && onAction != null) ...[
                  SizedBox(height: spacing.lg),
                  AppButton.primary(
                    text: actionLabel!,
                    onPressed: onAction,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
