import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed text button component.
class AppTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final Color? color;

  const AppTextButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final sizing = theme.sizing;
    final buttonColor = color ?? colors.primary;

    Widget child;
    final iconSize = sizing.iconSm;

    if (isLoading) {
      child = SizedBox(
        width: iconSize,
        height: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation(buttonColor),
        ),
      );
    } else if (icon != null) {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: iconSize),
          SizedBox(width: theme.spacing.xs),
          Text(text),
        ],
      );
    } else {
      child = Text(text);
    }

    return Semantics(
      button: true,
      enabled: onPressed != null && !isLoading,
      label: isLoading ? '$text, loading' : text,
      child: TextButton(
        onPressed: isLoading ? null : onPressed,
        style: TextButton.styleFrom(
          foregroundColor: buttonColor,
          minimumSize: Size(sizing.minTapTarget, sizing.minTapTarget),
        ),
        child: child,
      ),
    );
  }
}
