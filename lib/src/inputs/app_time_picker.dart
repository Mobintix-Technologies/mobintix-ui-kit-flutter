import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed time picker field that opens the platform time picker on tap.
///
/// ```dart
/// AppTimePicker(
///   label: 'Appointment Time',
///   value: _time,
///   onChanged: (t) => setState(() => _time = t),
/// )
/// ```
class AppTimePicker extends StatelessWidget {
  final TimeOfDay? value;
  final ValueChanged<TimeOfDay>? onChanged;
  final String? label;
  final String? hint;
  final String? errorText;
  final String? semanticLabel;
  final String Function(TimeOfDay)? formatter;

  const AppTimePicker({
    super.key,
    this.value,
    this.onChanged,
    this.label,
    this.hint,
    this.errorText,
    this.semanticLabel,
    this.formatter,
  });

  String _formatTime(TimeOfDay time) {
    if (formatter != null) return formatter!(time);
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> _pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: value ?? TimeOfDay.now(),
    );
    if (picked != null) {
      onChanged?.call(picked);
    }
  }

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
          GestureDetector(
            onTap: onChanged != null ? () => _pickTime(context) : null,
            child: InputDecorator(
              decoration: InputDecoration(
                filled: true,
                fillColor: colors.inputBackground,
                hintText: hint ?? 'Select time',
                hintStyle: theme.typography.bodyMediumStyle.copyWith(
                  color: colors.textDisabled,
                ),
                suffixIcon: Icon(
                  Icons.access_time_outlined,
                  color: colors.textSecondary,
                  size: theme.sizing.iconSm,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius.md),
                  borderSide: BorderSide(color: colors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius.md),
                  borderSide: BorderSide(color: colors.border),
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
              child: value != null
                  ? Text(
                      _formatTime(value!),
                      style: theme.typography.bodyMediumStyle.copyWith(
                        color: colors.textPrimary,
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
