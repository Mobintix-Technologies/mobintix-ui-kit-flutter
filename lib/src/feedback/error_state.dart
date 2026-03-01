import 'package:flutter/material.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';
import '../buttons/app_button.dart';

/// Error state widget for displaying errors.
class ErrorState extends StatelessWidget {
  final String title;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData? icon;

  const ErrorState({
    super.key,
    required this.title,
    this.description,
    this.actionLabel,
    this.onAction,
    this.icon,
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
                Container(
                  padding: EdgeInsets.all(spacing.lg),
                  decoration: BoxDecoration(
                    color: colors.error.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon ?? Icons.error_outline,
                    size: iconSize,
                    color: colors.error,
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
                if (onAction != null && actionLabel != null) ...[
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
