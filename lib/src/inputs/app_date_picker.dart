import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Themed date picker field that opens the platform date picker on tap.
///
/// ```dart
/// AppDatePicker(
///   label: 'Date of Birth',
///   value: _dob,
///   onChanged: (d) => setState(() => _dob = d),
/// )
/// ```
class AppDatePicker extends StatelessWidget {
  final DateTime? value;
  final ValueChanged<DateTime>? onChanged;
  final String? label;
  final String? hint;
  final String? errorText;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? semanticLabel;
  final String Function(DateTime)? formatter;

  const AppDatePicker({
    super.key,
    this.value,
    this.onChanged,
    this.label,
    this.hint,
    this.errorText,
    this.firstDate,
    this.lastDate,
    this.semanticLabel,
    this.formatter,
  });

  String _formatDate(DateTime date) {
    if (formatter != null) return formatter!(date);
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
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
            onTap: onChanged != null ? () => _pickDate(context) : null,
            child: InputDecorator(
              decoration: InputDecoration(
                filled: true,
                fillColor: colors.inputBackground,
                hintText: hint ?? 'Select date',
                hintStyle: theme.typography.bodyMediumStyle.copyWith(
                  color: colors.textDisabled,
                ),
                suffixIcon: Icon(
                  Icons.calendar_today_outlined,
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
                      _formatDate(value!),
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
