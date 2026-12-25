import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Banner variant for semantic coloring.
enum AppBannerVariant { info, success, warning, error }

/// Themed inline banner for announcements, warnings, or promotions.
///
/// ```dart
/// AppBanner(
///   message: 'Your trial expires in 3 days',
///   variant: AppBannerVariant.warning,
///   action: TextButton(onPressed: () {}, child: Text('Upgrade')),
/// )
/// ```
class AppBanner extends StatelessWidget {
  final String message;
  final AppBannerVariant variant;
  final Widget? action;
  final VoidCallback? onDismiss;
  final IconData? icon;
  final String? semanticLabel;

  const AppBanner({
    super.key,
    required this.message,
    this.variant = AppBannerVariant.info,
    this.action,
    this.onDismiss,
    this.icon,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    Color bgColor;
    Color fgColor;
    IconData defaultIcon;

    switch (variant) {
      case AppBannerVariant.info:
        bgColor = colors.info.withValues(alpha: 0.1);
        fgColor = colors.info;
        defaultIcon = Icons.info_outline;
        break;
      case AppBannerVariant.success:
        bgColor = colors.success.withValues(alpha: 0.1);
        fgColor = colors.success;
        defaultIcon = Icons.check_circle_outline;
        break;
      case AppBannerVariant.warning:
        bgColor = colors.warning.withValues(alpha: 0.1);
        fgColor = colors.warning;
        defaultIcon = Icons.warning_amber_rounded;
        break;
      case AppBannerVariant.error:
        bgColor = colors.error.withValues(alpha: 0.1);
        fgColor = colors.error;
        defaultIcon = Icons.error_outline;
        break;
    }

    return Semantics(
      label: semanticLabel ?? message,
      child: Container(
        padding: EdgeInsets.all(spacing.md),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(radius.md),
          border: Border.all(color: fgColor.withValues(alpha: 0.3)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon ?? defaultIcon,
              color: fgColor,
              size: theme.sizing.iconSm,
            ),
            SizedBox(width: spacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message,
                    style: theme.typography.bodyMediumStyle.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  if (action != null) ...[
                    SizedBox(height: spacing.xs),
                    action!,
                  ],
                ],
              ),
            ),
            if (onDismiss != null) ...[
              SizedBox(width: spacing.xs),
              GestureDetector(
                onTap: onDismiss,
                child: Icon(
                  Icons.close,
                  color: colors.textSecondary,
                  size: theme.sizing.iconSm,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
