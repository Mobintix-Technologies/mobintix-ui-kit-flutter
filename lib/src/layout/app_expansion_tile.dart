import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed accordion / collapsible section.
///
/// ```dart
/// AppExpansionTile(
///   title: 'FAQ Question',
///   children: [Text('Answer here')],
/// )
/// ```
class AppExpansionTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget> children;
  final bool initiallyExpanded;
  final ValueChanged<bool>? onExpansionChanged;
  final String? semanticLabel;

  const AppExpansionTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    required this.children,
    this.initiallyExpanded = false,
    this.onExpansionChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    return Semantics(
      label: semanticLabel ?? title,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(
            title,
            style: theme.typography.bodyLargeStyle.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: subtitle != null
              ? Text(
                  subtitle!,
                  style: theme.typography.bodySmallStyle.copyWith(
                    color: colors.textSecondary,
                  ),
                )
              : null,
          leading: leading,
          initiallyExpanded: initiallyExpanded,
          onExpansionChanged: onExpansionChanged,
          iconColor: colors.textSecondary,
          collapsedIconColor: colors.textSecondary,
          tilePadding: EdgeInsets.symmetric(
            horizontal: spacing.lg,
            vertical: spacing.xs,
          ),
          childrenPadding: EdgeInsets.fromLTRB(
            spacing.lg,
            0,
            spacing.lg,
            spacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.md),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.md),
          ),
          children: children,
        ),
      ),
    );
  }
}
