import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';
import '../buttons/app_button.dart';

/// Show a confirmation dialog.
Future<bool> showConfirmDialog({
  required BuildContext context,
  required String title,
  String? message,
  required String confirmLabel,
  required String cancelLabel,
  bool isDangerous = false,
}) async {
  final theme = context.appTheme;
  final colors = theme.colors;
  final spacing = theme.spacing;
  final radius = theme.radius;
  final sizing = theme.sizing;

  final result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return ConstrainedBox(
        constraints: BoxConstraints(maxWidth: sizing.dialogMaxWidth),
        child: AlertDialog(
          backgroundColor: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.lg),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontFamily: theme.typography.fontFamily,
              fontWeight: FontWeight.w600,
              color: colors.textPrimary,
            ),
          ),
          content: message != null
              ? Text(
                  message,
                  style: TextStyle(
                    fontFamily: theme.typography.fontFamily,
                    color: colors.textSecondary,
                  ),
                )
              : null,
          actions: [
            AppButton.ghost(
              text: cancelLabel,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            isDangerous
                ? AppButton.danger(
                    text: confirmLabel,
                    onPressed: () => Navigator.of(context).pop(true),
                  )
                : AppButton.primary(
                    text: confirmLabel,
                    onPressed: () => Navigator.of(context).pop(true),
                  ),
          ],
          actionsPadding: EdgeInsets.all(spacing.md),
        ),
      );
    },
  );

  return result ?? false;
}
