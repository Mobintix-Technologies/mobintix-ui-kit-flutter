import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// A single segment for [AppSegmentedControl].
class AppSegment<T> {
  final T value;
  final String label;
  final IconData? icon;

  const AppSegment({
    required this.value,
    required this.label,
    this.icon,
  });
}

/// Themed segmented control / toggle button group.
///
/// ```dart
/// AppSegmentedControl<String>(
///   value: _view,
///   segments: const [
///     AppSegment(value: 'list', label: 'List', icon: Icons.list),
///     AppSegment(value: 'grid', label: 'Grid', icon: Icons.grid_view),
///   ],
///   onChanged: (v) => setState(() => _view = v),
/// )
/// ```
class AppSegmentedControl<T> extends StatelessWidget {
  final T value;
  final List<AppSegment<T>> segments;
  final ValueChanged<T>? onChanged;
  final String? semanticLabel;

  const AppSegmentedControl({
    super.key,
    required this.value,
    required this.segments,
    this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    return Semantics(
      label: semanticLabel,
      child: Container(
        padding: EdgeInsets.all(spacing.xxs),
        decoration: BoxDecoration(
          color: colors.inputBackground,
          borderRadius: BorderRadius.circular(radius.md),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: segments.map((segment) {
            final selected = segment.value == value;
            return Expanded(
              child: GestureDetector(
                onTap: onChanged != null
                    ? () => onChanged!(segment.value)
                    : null,
                child: AnimatedContainer(
                  duration: theme.durations.fast,
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.md,
                    vertical: spacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? colors.surface : Colors.transparent,
                    borderRadius: BorderRadius.circular(radius.sm),
                    boxShadow: selected
                        ? [theme.shadows.sm]
                        : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (segment.icon != null) ...[
                        Icon(
                          segment.icon,
                          size: theme.sizing.iconXs,
                          color: selected
                              ? colors.primary
                              : colors.textSecondary,
                        ),
                        SizedBox(width: spacing.xs),
                      ],
                      Flexible(
                        child: Text(
                          segment.label,
                          style: theme.typography.labelMediumStyle.copyWith(
                            color: selected
                                ? colors.primary
                                : colors.textSecondary,
                            fontWeight:
                                selected ? FontWeight.w600 : FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
