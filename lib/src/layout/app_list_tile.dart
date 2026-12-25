import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Configurable themed list tile for settings, menus, and general lists.
///
/// Unlike Flutter's [ListTile], this reads all styling from [AppThemeScope]
/// tokens and provides a consistent look across the kit.
///
/// ```dart
/// AppListTile(
///   leading: Icon(Icons.notifications),
///   title: 'Notifications',
///   subtitle: 'Manage notification preferences',
///   trailing: AppSwitch(value: true, onChanged: (_) {}),
///   onTap: () {},
/// )
/// ```
class AppListTile extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final bool dense;
  final bool showDivider;

  const AppListTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.semanticLabel,
    this.dense = false,
    this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    final content = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: spacing.lg,
        vertical: dense ? spacing.sm : spacing.md,
      ),
      child: Row(
        children: [
          if (leading != null) ...[
            IconTheme(
              data: IconThemeData(
                color: colors.textSecondary,
                size: theme.sizing.iconMd,
              ),
              child: leading!,
            ),
            SizedBox(width: spacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: theme.typography.bodyLargeStyle.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: spacing.xxs),
                  Text(
                    subtitle!,
                    style: theme.typography.bodySmallStyle.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            SizedBox(width: spacing.md),
            trailing!,
          ] else if (onTap != null) ...[
            SizedBox(width: spacing.md),
            Icon(
              Icons.chevron_right,
              color: colors.textDisabled,
              size: theme.sizing.iconMd,
            ),
          ],
        ],
      ),
    );

    Widget tile;
    if (onTap != null) {
      tile = InkWell(onTap: onTap, child: content);
    } else {
      tile = content;
    }

    return Semantics(
      label: semanticLabel ?? title,
      button: onTap != null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          tile,
          if (showDivider)
            Divider(
              height: 1,
              thickness: 1,
              color: colors.divider,
              indent: leading != null
                  ? spacing.lg + theme.sizing.iconMd + spacing.md
                  : spacing.lg,
              endIndent: spacing.lg,
            ),
        ],
      ),
    );
  }
}
