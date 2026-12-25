import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// A single menu option for [AppPopupMenu].
class AppPopupMenuItem<T> {
  final T value;
  final String label;
  final IconData? icon;
  final bool destructive;

  const AppPopupMenuItem({
    required this.value,
    required this.label,
    this.icon,
    this.destructive = false,
  });
}

/// Themed popup menu.
///
/// ```dart
/// AppPopupMenu<String>(
///   items: [
///     AppPopupMenuItem(value: 'edit', label: 'Edit', icon: Icons.edit),
///     AppPopupMenuItem(value: 'delete', label: 'Delete', icon: Icons.delete, destructive: true),
///   ],
///   onSelected: (v) => handleAction(v),
/// )
/// ```
class AppPopupMenu<T> extends StatelessWidget {
  final List<AppPopupMenuItem<T>> items;
  final ValueChanged<T> onSelected;
  final Widget? child;
  final IconData icon;
  final String? tooltip;
  final String? semanticLabel;

  const AppPopupMenu({
    super.key,
    required this.items,
    required this.onSelected,
    this.child,
    this.icon = Icons.more_vert,
    this.tooltip,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final radius = theme.radius;
    final spacing = theme.spacing;

    return Semantics(
      label: semanticLabel ?? tooltip,
      child: PopupMenuButton<T>(
        onSelected: onSelected,
        tooltip: tooltip,
        icon: child == null ? Icon(icon, color: colors.textSecondary) : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius.md),
        ),
        color: colors.surface,
        elevation: 4,
        position: PopupMenuPosition.under,
        itemBuilder: (_) => items.map((item) {
          final textColor = item.destructive
              ? colors.error
              : colors.textPrimary;
          return PopupMenuItem<T>(
            value: item.value,
            child: Row(
              children: [
                if (item.icon != null) ...[
                  Icon(item.icon, size: theme.sizing.iconSm, color: textColor),
                  SizedBox(width: spacing.sm),
                ],
                Text(
                  item.label,
                  style: theme.typography.bodyMediumStyle.copyWith(
                    color: textColor,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        child: child,
      ),
    );
  }
}
