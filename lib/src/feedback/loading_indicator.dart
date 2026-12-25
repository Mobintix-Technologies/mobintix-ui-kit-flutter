import 'package:material_ui/material_ui.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Themed loading indicator.
///
/// Named [AppLoadingIndicator] so it does not collide with Material 3
/// Expressive's [LoadingIndicator] from `package:material_ui`.
class AppLoadingIndicator extends StatelessWidget {
  final double? size;
  final Color? color;
  final double strokeWidth;
  final String? semanticLabel;

  const AppLoadingIndicator({
    super.key,
    this.size,
    this.color,
    this.strokeWidth = 2.5,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final indicatorColor = color ?? theme.colors.primary;
    final indicatorSize = size ?? theme.sizing.iconMd.toDouble();

    return Semantics(
      label: semanticLabel ?? 'Loading',
      child: SizedBox(
        width: indicatorSize,
        height: indicatorSize,
        child: Responsive.shouldReduceMotion(context)
            ? Icon(
                Icons.hourglass_empty,
                size: indicatorSize,
                color: indicatorColor,
              )
            : CircularProgressIndicator(
                strokeWidth: strokeWidth,
                valueColor: AlwaysStoppedAnimation(indicatorColor),
              ),
      ),
    );
  }
}

/// Full-screen loading overlay.
class LoadingOverlay extends StatelessWidget {
  final String? message;

  const LoadingOverlay({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Semantics(
      label: message ?? 'Loading',
      child: Container(
        color: colors.overlay,
        child: Center(
          child: Container(
            padding: EdgeInsets.all(spacing.xl),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(theme.radius.lg),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppLoadingIndicator(size: 40),
                if (message != null) ...[
                  SizedBox(height: spacing.md),
                  Text(
                    message!,
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: theme.typography.bodyMedium,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
