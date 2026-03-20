import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Predefined status types with semantic colors.
enum AppStatus { online, offline, busy, away }

/// Themed status indicator dot with optional label.
///
/// ```dart
/// AppStatusIndicator(status: AppStatus.online)
/// AppStatusIndicator(status: AppStatus.busy, showLabel: true)
/// AppStatusIndicator.custom(color: Colors.purple, label: 'In meeting')
/// ```
class AppStatusIndicator extends StatelessWidget {
  final AppStatus? status;
  final Color? customColor;
  final String? customLabel;
  final bool showLabel;
  final double dotSize;
  final String? semanticLabel;

  const AppStatusIndicator({
    super.key,
    required AppStatus this.status,
    this.showLabel = false,
    this.dotSize = 10,
    this.semanticLabel,
  })  : customColor = null,
        customLabel = null;

  const AppStatusIndicator.custom({
    super.key,
    required Color this.customColor,
    this.customLabel,
    this.showLabel = true,
    this.dotSize = 10,
    this.semanticLabel,
  }) : status = null;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    Color dotColor;
    String label;

    if (customColor != null) {
      dotColor = customColor!;
      label = customLabel ?? '';
    } else {
      switch (status!) {
        case AppStatus.online:
          dotColor = colors.success;
          label = 'Online';
          break;
        case AppStatus.offline:
          dotColor = colors.textDisabled;
          label = 'Offline';
          break;
        case AppStatus.busy:
          dotColor = colors.error;
          label = 'Busy';
          break;
        case AppStatus.away:
          dotColor = colors.warning;
          label = 'Away';
          break;
      }
    }

    final dot = Container(
      width: dotSize,
      height: dotSize,
      decoration: BoxDecoration(
        color: dotColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: colors.surface,
          width: 1.5,
        ),
      ),
    );

    if (!showLabel) {
      return Semantics(
        label: semanticLabel ?? label,
        child: dot,
      );
    }

    return Semantics(
      label: semanticLabel ?? label,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          dot,
          SizedBox(width: spacing.xs),
          Text(
            customLabel ?? label,
            style: theme.typography.labelSmallStyle.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
