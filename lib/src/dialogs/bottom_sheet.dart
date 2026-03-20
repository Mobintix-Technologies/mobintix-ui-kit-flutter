import 'package:flutter/material.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Show a themed bottom sheet on mobile, or a centered dialog on
/// tablet / desktop / web.
Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required Widget child,
  String? title,
  bool isDismissible = true,
  bool enableDrag = true,
  bool isScrollControlled = false,
}) {
  final theme = context.appTheme;
  final colors = theme.colors;
  final spacing = theme.spacing;
  final radius = theme.radius;
  final sizing = theme.sizing;

  Widget buildTitle() {
    return Padding(
      padding: EdgeInsets.all(spacing.lg),
      child: Text(
        title!,
        style: TextStyle(
          fontSize: theme.typography.titleMedium,
          fontWeight: FontWeight.w600,
          color: colors.textPrimary,
        ),
      ),
    );
  }

  if (!Responsive.isMobile(context)) {
    return showDialog<T>(
      context: context,
      barrierDismissible: isDismissible,
      builder: (context) {
        return Dialog(
          backgroundColor: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.xl),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: sizing.dialogMaxWidth),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) buildTitle(),
                Flexible(child: child),
              ],
            ),
          ),
        );
      },
    );
  }

  return showModalBottomSheet<T>(
    context: context,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    isScrollControlled: isScrollControlled,
    backgroundColor: colors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(radius.xl),
      ),
    ),
    builder: (context) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(top: spacing.sm),
              width: sizing.dragHandleWidth,
              height: sizing.dragHandleHeight,
              decoration: BoxDecoration(
                color: colors.border,
                borderRadius: BorderRadius.circular(radius.full),
              ),
            ),
            if (title != null) buildTitle(),
            child,
          ],
        ),
      );
    },
  );
}

/// Bottom sheet option item.
///
/// Set [autoDismiss] to `false` if the caller needs to control when the
/// sheet is dismissed (e.g. to show a confirmation dialog first).
class BottomSheetOption extends StatelessWidget {
  final IconData? icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final Color? iconColor;
  final bool isDestructive;
  final bool autoDismiss;

  const BottomSheetOption({
    super.key,
    this.icon,
    required this.label,
    this.subtitle,
    required this.onTap,
    this.iconColor,
    this.isDestructive = false,
    this.autoDismiss = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final color =
        isDestructive ? colors.error : (iconColor ?? colors.textPrimary);

    return Semantics(
      button: true,
      label: label,
      child: ListTile(
        leading: icon != null ? Icon(icon, color: color) : null,
        title: Text(
          label,
          style: TextStyle(
            color: isDestructive ? colors.error : colors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: TextStyle(color: colors.textSecondary),
              )
            : null,
        onTap: () {
          if (autoDismiss) Navigator.of(context).pop();
          onTap();
        },
        contentPadding: EdgeInsets.symmetric(horizontal: spacing.lg),
      ),
    );
  }
}
