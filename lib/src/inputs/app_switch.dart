import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Themed toggle switch with an optional label.
///
/// Reads all visual tokens from [AppThemeScope] — no hard-coded colors.
///
/// ```dart
/// AppSwitch(
///   value: _notifications,
///   onChanged: (v) => setState(() => _notifications = v),
///   label: 'Enable notifications',
/// )
/// ```
class AppSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? subtitle;
  final String? semanticLabel;
  final bool dense;

  const AppSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
    this.subtitle,
    this.semanticLabel,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    final toggle = Switch(
      value: value,
      onChanged: onChanged,
      activeThumbColor: colors.onPrimary,
      activeTrackColor: colors.primary,
      inactiveThumbColor: colors.textDisabled,
      inactiveTrackColor: colors.disabled,
    );

    if (label == null) {
      return Semantics(
        label: semanticLabel,
        toggled: value,
        child: toggle,
      );
    }

    return Semantics(
      label: semanticLabel ?? label,
      toggled: value,
      child: GestureDetector(
        onTap: onChanged != null ? () => onChanged!(!value) : null,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: dense ? spacing.xs : spacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label!,
                      style: theme.typography.bodyLargeStyle.copyWith(
                        color: onChanged != null
                            ? colors.textPrimary
                            : colors.textDisabled,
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
              SizedBox(width: spacing.md),
              toggle,
            ],
          ),
        ),
      ),
    );
  }
}
