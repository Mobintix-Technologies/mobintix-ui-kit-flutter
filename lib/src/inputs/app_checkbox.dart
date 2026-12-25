import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed checkbox with an optional label and support for the indeterminate
/// (tristate) state.
///
/// ```dart
/// AppCheckbox(
///   value: _agreed,
///   onChanged: (v) => setState(() => _agreed = v!),
///   label: 'I agree to the terms',
/// )
/// ```
class AppCheckbox extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final String? label;
  final String? subtitle;
  final String? semanticLabel;
  final bool tristate;
  final bool dense;

  const AppCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
    this.subtitle,
    this.semanticLabel,
    this.tristate = false,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    final checkbox = Checkbox(
      value: value,
      onChanged: onChanged,
      tristate: tristate,
      activeColor: colors.primary,
      checkColor: colors.onPrimary,
      side: BorderSide(color: colors.border, width: 1.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(theme.radius.xs),
      ),
    );

    if (label == null) {
      return Semantics(
        label: semanticLabel,
        checked: value ?? false,
        child: checkbox,
      );
    }

    return Semantics(
      label: semanticLabel ?? label,
      checked: value ?? false,
      child: GestureDetector(
        onTap: onChanged != null
            ? () {
                if (tristate) {
                  onChanged!(
                    value == null
                        ? true
                        : value == true
                        ? false
                        : null,
                  );
                } else {
                  onChanged!(!(value ?? false));
                }
              }
            : null,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: dense ? spacing.xxs : spacing.xs,
          ),
          child: Row(
            crossAxisAlignment: subtitle != null
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              checkbox,
              SizedBox(width: spacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label!,
                      style: theme.typography.bodyMediumStyle.copyWith(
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
            ],
          ),
        ),
      ),
    );
  }
}
