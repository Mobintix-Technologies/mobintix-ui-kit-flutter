import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';
import 'app_card.dart';

/// A generic list-detail card with a leading widget, title/subtitle column,
/// and an optional trailing widget.
///
/// This replaces the previous domain-specific `TransactionCard` with a
/// reusable layout that works for any list item (transactions, orders,
/// notifications, contacts, etc.).
///
/// ```dart
/// ListDetailCard(
///   leading: Icon(Icons.payment),
///   title: 'Payment received',
///   subtitle: 'From John Doe',
///   trailing: Text('+\$50.00'),
///   onTap: () {},
/// )
/// ```
class ListDetailCard extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final String? caption;
  final Widget? trailing;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final Color? leadingBackgroundColor;

  const ListDetailCard({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.caption,
    this.trailing,
    this.onTap,
    this.semanticLabel,
    this.leadingBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    return AppCard(
      onTap: onTap,
      semanticLabel: semanticLabel ?? title,
      padding: EdgeInsets.all(spacing.md),
      child: Row(
        children: [
          if (leading != null) ...[
            if (leadingBackgroundColor != null)
              Container(
                padding: EdgeInsets.all(spacing.sm),
                decoration: BoxDecoration(
                  color: leadingBackgroundColor!.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(theme.radius.md),
                ),
                child: leading,
              )
            else
              leading!,
            SizedBox(width: spacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.typography.bodyMediumStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) ...[
                  SizedBox(height: spacing.xxs),
                  Text(
                    subtitle!,
                    style: theme.typography.bodySmallStyle.copyWith(
                      color: colors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (caption != null) ...[
                  SizedBox(height: spacing.xxs),
                  Text(
                    caption!,
                    style: theme.typography.labelSmallStyle.copyWith(
                      color: colors.textDisabled,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
