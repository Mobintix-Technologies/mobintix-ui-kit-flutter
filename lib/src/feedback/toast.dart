import 'package:material_ui/material_ui.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Toast type for different visual styles.
enum ToastType { info, success, warning, error }

/// Show a themed toast message.
void showAppToast(
  BuildContext context, {
  required String message,
  ToastType type = ToastType.info,
  Duration duration = const Duration(seconds: 3),
  VoidCallback? onAction,
  String? actionLabel,
}) {
  final theme = context.appTheme;
  final colors = theme.colors;
  final sizing = theme.sizing;

  Color backgroundColor;
  Color textColor;
  IconData icon;

  switch (type) {
    case ToastType.info:
      backgroundColor = colors.info;
      textColor = colors.onInfo;
      icon = Icons.info_outline;
      break;
    case ToastType.success:
      backgroundColor = colors.success;
      textColor = colors.onSuccess;
      icon = Icons.check_circle_outline;
      break;
    case ToastType.warning:
      backgroundColor = colors.warning;
      textColor = colors.onWarning;
      icon = Icons.warning_amber_outlined;
      break;
    case ToastType.error:
      backgroundColor = colors.error;
      textColor = colors.onError;
      icon = Icons.error_outline;
      break;
  }

  final snackBarWidth = Responsive.isMobile(context)
      ? null
      : sizing.dialogMaxWidth;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      width: snackBarWidth,
      content: Row(
        children: [
          Icon(icon, color: textColor),
          SizedBox(width: theme.spacing.sm),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColor,
                fontFamily: theme.typography.fontFamily,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: backgroundColor,
      duration: duration,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(theme.radius.md),
      ),
      action: actionLabel != null && onAction != null
          ? SnackBarAction(
              label: actionLabel,
              textColor: textColor,
              onPressed: onAction,
            )
          : null,
    ),
  );
}
