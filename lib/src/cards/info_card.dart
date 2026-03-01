import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';
import 'app_card.dart';

/// Information card with icon, title, and optional value.
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? value;
  final String? subtitle;
  final Color? iconColor;
  final VoidCallback? onTap;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.subtitle,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final sizing = theme.sizing;

    return AppCard(
      onTap: onTap,
      semanticLabel: '$title${value != null ? ', $value' : ''}',
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(spacing.md),
            decoration: BoxDecoration(
              color: (iconColor ?? colors.primary).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(theme.radius.md),
            ),
            child: Icon(
              icon,
              color: iconColor ?? colors.primary,
              size: sizing.iconMd,
            ),
          ),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: theme.typography.bodyMedium,
                    color: colors.textSecondary,
                  ),
                ),
                if (value != null)
                  Text(
                    value!,
                    style: TextStyle(
                      fontSize: theme.typography.titleMedium,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: theme.typography.labelSmall,
                      color: colors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              Icons.chevron_right,
              color: colors.textSecondary,
            ),
        ],
      ),
    );
  }
}
