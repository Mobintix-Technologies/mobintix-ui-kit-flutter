import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Snack bar variant for semantic coloring.
enum AppSnackBarVariant { info, success, warning, error }

/// Themed snackbar helper.
///
/// This is a **static utility** rather than a widget. Call it from any
/// `BuildContext`:
///
/// ```dart
/// AppSnackBar.show(
///   context,
///   message: 'Item saved',
///   variant: AppSnackBarVariant.success,
///   action: SnackBarAction(label: 'UNDO', onPressed: _undo),
/// )
/// ```
class AppSnackBar {
  AppSnackBar._();

  static void show(
    BuildContext context, {
    required String message,
    AppSnackBarVariant variant = AppSnackBarVariant.info,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    bool showIcon = true,
  }) {
    final theme = AppThemeScope.of(context);
    final colors = theme.colors;
    final radius = theme.radius;

    Color bgColor;
    Color fgColor;
    IconData icon;

    switch (variant) {
      case AppSnackBarVariant.info:
        bgColor = colors.info;
        fgColor = colors.onInfo;
        icon = Icons.info_outline;
        break;
      case AppSnackBarVariant.success:
        bgColor = colors.success;
        fgColor = colors.onSuccess;
        icon = Icons.check_circle_outline;
        break;
      case AppSnackBarVariant.warning:
        bgColor = colors.warning;
        fgColor = colors.onWarning;
        icon = Icons.warning_amber_rounded;
        break;
      case AppSnackBarVariant.error:
        bgColor = colors.error;
        fgColor = colors.onError;
        icon = Icons.error_outline;
        break;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              if (showIcon) ...[
                Icon(icon, color: fgColor, size: theme.sizing.iconSm),
                SizedBox(width: theme.spacing.sm),
              ],
              Expanded(
                child: Text(
                  message,
                  style: theme.typography.bodyMediumStyle.copyWith(
                    color: fgColor,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: bgColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.md),
          ),
          margin: EdgeInsets.all(theme.spacing.md),
          duration: duration,
          action: action,
        ),
      );
  }
}
