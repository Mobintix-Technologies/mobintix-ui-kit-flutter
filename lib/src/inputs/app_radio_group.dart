import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// A single option for [AppRadioGroup].
class AppRadioOption<T> {
  final T value;
  final String label;
  final String? subtitle;
  final bool enabled;

  const AppRadioOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.enabled = true,
  });
}

/// Themed radio button group.
///
/// ```dart
/// AppRadioGroup<String>(
///   value: _selected,
///   options: const [
///     AppRadioOption(value: 'email', label: 'Email'),
///     AppRadioOption(value: 'sms', label: 'SMS'),
///   ],
///   onChanged: (v) => setState(() => _selected = v),
/// )
/// ```
class AppRadioGroup<T> extends StatelessWidget {
  final T? value;
  final List<AppRadioOption<T>> options;
  final ValueChanged<T>? onChanged;
  final String? semanticLabel;
  final bool dense;

  const AppRadioGroup({
    super.key,
    required this.value,
    required this.options,
    this.onChanged,
    this.semanticLabel,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Semantics(
      label: semanticLabel,
      child: RadioGroup<T>(
        groupValue: value,
        onChanged: onChanged != null
            ? (T? v) {
                if (v != null) onChanged!(v);
              }
            : (T? _) {},
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: options.map((option) {
            final enabled = option.enabled && onChanged != null;

            return GestureDetector(
              onTap: enabled ? () => onChanged!(option.value) : null,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: dense ? spacing.xxs : spacing.xs,
                ),
                child: Row(
                  crossAxisAlignment: option.subtitle != null
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Radio<T>(
                      value: option.value,
                      enabled: enabled,
                    ),
                    SizedBox(width: spacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            option.label,
                            style: theme.typography.bodyMediumStyle.copyWith(
                              color: enabled
                                  ? colors.textPrimary
                                  : colors.textDisabled,
                            ),
                          ),
                          if (option.subtitle != null) ...[
                            SizedBox(height: spacing.xxs),
                            Text(
                              option.subtitle!,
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
            );
          }).toList(),
        ),
      ),
    );
  }
}
