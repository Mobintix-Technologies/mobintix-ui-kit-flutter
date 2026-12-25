import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// A single option for [AppDropdown].
class AppDropdownOption<T> {
  final T value;
  final String label;
  final IconData? icon;

  const AppDropdownOption({
    required this.value,
    required this.label,
    this.icon,
  });
}

/// Themed dropdown selector that matches the UI Kit styling.
///
/// ```dart
/// AppDropdown<String>(
///   value: _country,
///   label: 'Country',
///   options: const [
///     AppDropdownOption(value: 'us', label: 'United States'),
///     AppDropdownOption(value: 'uk', label: 'United Kingdom'),
///   ],
///   onChanged: (v) => setState(() => _country = v),
/// )
/// ```
class AppDropdown<T> extends StatelessWidget {
  final T? value;
  final List<AppDropdownOption<T>> options;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final String? hint;
  final String? errorText;
  final String? semanticLabel;
  final bool isExpanded;
  final bool enabled;

  const AppDropdown({
    super.key,
    required this.value,
    required this.options,
    this.onChanged,
    this.label,
    this.hint,
    this.errorText,
    this.semanticLabel,
    this.isExpanded = true,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    return Semantics(
      label: semanticLabel ?? label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (label != null) ...[
            Text(
              label!,
              style: theme.typography.labelLargeStyle.copyWith(
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: spacing.sm),
          ],
          DropdownButtonFormField<T>(
            initialValue: value,
            isExpanded: isExpanded,
            enabled: enabled,
            onChanged: enabled ? onChanged : null,
            hint: hint != null
                ? Text(
                    hint!,
                    style: theme.typography.bodyMediumStyle.copyWith(
                      color: colors.textDisabled,
                    ),
                  )
                : null,
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: colors.textSecondary,
            ),
            dropdownColor: colors.surface,
            style: theme.typography.bodyMediumStyle.copyWith(
              color: colors.textPrimary,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: colors.inputBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius.md),
                borderSide: BorderSide(color: colors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius.md),
                borderSide: BorderSide(color: colors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius.md),
                borderSide: BorderSide(
                  color: colors.primary,
                  width: theme.sizing.focusBorderWidth,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius.md),
                borderSide: BorderSide(color: colors.error),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: spacing.md,
                vertical: spacing.md,
              ),
              errorText: errorText,
            ),
            items: options.map((option) {
              return DropdownMenuItem<T>(
                value: option.value,
                child: Row(
                  children: [
                    if (option.icon != null) ...[
                      Icon(
                        option.icon,
                        size: theme.sizing.iconSm,
                        color: colors.textSecondary,
                      ),
                      SizedBox(width: spacing.sm),
                    ],
                    Text(option.label),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
