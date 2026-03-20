import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Themed slider with optional label and value display.
///
/// ```dart
/// AppSlider(
///   value: _volume,
///   label: 'Volume',
///   min: 0,
///   max: 100,
///   showValue: true,
///   onChanged: (v) => setState(() => _volume = v),
/// )
/// ```
class AppSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final int? divisions;
  final String? label;
  final bool showValue;
  final String Function(double)? valueFormatter;
  final String? semanticLabel;

  const AppSlider({
    super.key,
    required this.value,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.label,
    this.showValue = false,
    this.valueFormatter,
    this.semanticLabel,
  });

  String _formatValue(double v) {
    if (valueFormatter != null) return valueFormatter!(v);
    return v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Semantics(
      label: semanticLabel ?? label,
      value: _formatValue(value),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (label != null || showValue) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (label != null)
                  Text(
                    label!,
                    style: theme.typography.labelLargeStyle.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                if (showValue)
                  Text(
                    _formatValue(value),
                    style: theme.typography.labelLargeStyle.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
            SizedBox(height: spacing.xs),
          ],
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: colors.primary,
              inactiveTrackColor: colors.disabled,
              thumbColor: colors.primary,
              overlayColor: colors.primary.withValues(alpha: 0.12),
              valueIndicatorColor: colors.primary,
              valueIndicatorTextStyle:
                  theme.typography.labelSmallStyle.copyWith(
                color: colors.onPrimary,
              ),
            ),
            child: Slider(
              value: value,
              onChanged: onChanged,
              min: min,
              max: max,
              divisions: divisions,
              label: showValue ? _formatValue(value) : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// Themed range slider with optional label.
///
/// ```dart
/// AppRangeSlider(
///   values: _priceRange,
///   label: 'Price Range',
///   min: 0,
///   max: 1000,
///   onChanged: (v) => setState(() => _priceRange = v),
/// )
/// ```
class AppRangeSlider extends StatelessWidget {
  final RangeValues values;
  final ValueChanged<RangeValues>? onChanged;
  final double min;
  final double max;
  final int? divisions;
  final String? label;
  final bool showValues;
  final String Function(double)? valueFormatter;

  const AppRangeSlider({
    super.key,
    required this.values,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.label,
    this.showValues = false,
    this.valueFormatter,
  });

  String _format(double v) {
    if (valueFormatter != null) return valueFormatter!(v);
    return v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null || showValues) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (label != null)
                Text(
                  label!,
                  style: theme.typography.labelLargeStyle.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              if (showValues)
                Text(
                  '${_format(values.start)} – ${_format(values.end)}',
                  style: theme.typography.labelMediumStyle.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          SizedBox(height: spacing.xs),
        ],
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: colors.primary,
            inactiveTrackColor: colors.disabled,
            thumbColor: colors.primary,
            overlayColor: colors.primary.withValues(alpha: 0.12),
            valueIndicatorColor: colors.primary,
            valueIndicatorTextStyle: theme.typography.labelSmallStyle.copyWith(
              color: colors.onPrimary,
            ),
          ),
          child: RangeSlider(
            values: values,
            onChanged: onChanged,
            min: min,
            max: max,
            divisions: divisions,
            labels: showValues
                ? RangeLabels(_format(values.start), _format(values.end))
                : null,
          ),
        ),
      ],
    );
  }
}
