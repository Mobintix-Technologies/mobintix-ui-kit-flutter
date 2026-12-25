import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';
import '../buttons/app_button.dart';

/// Show a themed dialog.
Future<T?> showAppDialog<T>({
  required BuildContext context,
  required String title,
  String? message,
  Widget? content,
  String? primaryActionLabel,
  VoidCallback? onPrimaryAction,
  String? secondaryActionLabel,
  VoidCallback? onSecondaryAction,
  bool barrierDismissible = true,
}) {
  final theme = context.appTheme;
  final colors = theme.colors;
  final spacing = theme.spacing;
  final radius = theme.radius;
  final sizing = theme.sizing;

  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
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
          content:
              content ??
              (message != null
                  ? Text(
                      message,
                      style: TextStyle(
                        fontFamily: theme.typography.fontFamily,
                        color: colors.textSecondary,
                      ),
                    )
                  : null),
          actions: [
            if (secondaryActionLabel != null)
              AppButton.ghost(
                text: secondaryActionLabel,
                onPressed: () {
                  Navigator.of(context).pop();
                  onSecondaryAction?.call();
                },
              ),
            if (primaryActionLabel != null)
              AppButton.primary(
                text: primaryActionLabel,
                onPressed: () {
                  Navigator.of(context).pop();
                  onPrimaryAction?.call();
                },
              ),
          ],
          actionsPadding: EdgeInsets.all(spacing.md),
        ),
      );
    },
  );
}

/// Themed dialog widget.
class AppDialog extends StatelessWidget {
  final String title;
  final String? message;
  final Widget? content;
  final List<Widget>? actions;

  const AppDialog({
    super.key,
    required this.title,
    this.message,
    this.content,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    return AlertDialog(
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
      content:
          content ??
          (message != null
              ? Text(
                  message!,
                  style: TextStyle(
                    fontFamily: theme.typography.fontFamily,
                    color: colors.textSecondary,
                  ),
                )
              : null),
      actions: actions,
      actionsPadding: EdgeInsets.all(spacing.md),
    );
  }
}
