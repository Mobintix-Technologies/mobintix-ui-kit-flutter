import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Themed selection chip for tag selection, filters, and multi-choice inputs.
///
/// ```dart
/// AppChip(
///   label: 'Flutter',
///   selected: _tags.contains('Flutter'),
///   onSelected: (v) => _toggle('Flutter'),
/// )
/// ```
class AppChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final IconData? leadingIcon;
  final VoidCallback? onDeleted;
  final String? semanticLabel;

  const AppChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onSelected,
    this.leadingIcon,
    this.onDeleted,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final radius = theme.radius;

    return Semantics(
      label: semanticLabel ?? label,
      selected: selected,
      child: FilterChip(
        label: Text(
          label,
          style: theme.typography.labelMediumStyle.copyWith(
            color: selected ? colors.onPrimary : colors.textPrimary,
          ),
        ),
        selected: selected,
        onSelected: onSelected,
        avatar: leadingIcon != null
            ? Icon(
                leadingIcon,
                size: theme.sizing.iconXs,
                color: selected ? colors.onPrimary : colors.textSecondary,
              )
            : null,
        onDeleted: onDeleted,
        deleteIcon: onDeleted != null
            ? Icon(
                Icons.close,
                size: theme.sizing.iconXs,
              )
            : null,
        deleteIconColor: selected ? colors.onPrimary : colors.textSecondary,
        selectedColor: colors.primary,
        backgroundColor: colors.inputBackground,
        checkmarkColor: colors.onPrimary,
        side: BorderSide(
          color: selected ? colors.primary : colors.border,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius.full),
        ),
      ),
    );
  }
}

/// A group of [AppChip] widgets laid out in a [Wrap].
///
/// ```dart
/// AppChipGroup(
///   options: ['Design', 'Dev', 'QA'],
///   selected: _selected,
///   onChanged: (v) => setState(() => _selected = v),
/// )
/// ```
class AppChipGroup extends StatelessWidget {
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<Set<String>>? onChanged;
  final bool singleSelect;

  const AppChipGroup({
    super.key,
    required this.options,
    required this.selected,
    this.onChanged,
    this.singleSelect = false,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Wrap(
      spacing: spacing.sm,
      runSpacing: spacing.sm,
      children: options.map((option) {
        final isSelected = selected.contains(option);
        return AppChip(
          label: option,
          selected: isSelected,
          onSelected: onChanged != null
              ? (_) {
                  final updated = Set<String>.from(selected);
                  if (singleSelect) {
                    updated
                      ..clear()
                      ..add(option);
                  } else {
                    isSelected ? updated.remove(option) : updated.add(option);
                  }
                  onChanged!(updated);
                }
              : null,
        );
      }).toList(),
    );
  }
}
