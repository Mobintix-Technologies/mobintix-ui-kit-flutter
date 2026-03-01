import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/theme_scope.dart';

/// Themed text field component.
///
/// Use this instead of raw TextField or TextFormField.
///
/// Note: Validators must be provided by the caller (from feature module).
/// UI Kit does NOT provide default validators - that's business logic.
class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final int? maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final void Function()? onTap;
  final FocusNode? focusNode;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? prefix;
  final Widget? suffix;
  final EdgeInsets? contentPadding;
  final bool filled;
  final AutovalidateMode? autovalidateMode;

  const AppTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
    this.prefixIcon,
    this.suffixIcon,
    this.prefix,
    this.suffix,
    this.contentPadding,
    this.filled = true,
    this.autovalidateMode,
  });

  /// Email text field preset.
  ///
  /// Sets keyboard type, text action, and icon for email input.
  /// IMPORTANT: Validator must be provided by caller.
  const AppTextField.email({
    super.key,
    this.controller,
    required this.label,
    required this.hint,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    required this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
    this.autovalidateMode,
  })  : obscureText = false,
        maxLines = 1,
        maxLength = null,
        keyboardType = TextInputType.emailAddress,
        textInputAction = TextInputAction.next,
        textCapitalization = TextCapitalization.none,
        inputFormatters = null,
        prefixIcon = const Icon(Icons.email_outlined),
        suffixIcon = null,
        prefix = null,
        suffix = null,
        contentPadding = null,
        filled = true;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;
    final sizing = theme.sizing;

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      enabled: enabled,
      readOnly: readOnly,
      autofocus: autofocus,
      maxLines: maxLines,
      maxLength: maxLength,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      onTap: onTap,
      autovalidateMode: autovalidateMode,
      style: TextStyle(
        fontFamily: theme.typography.fontFamily,
        fontSize: theme.typography.bodyMedium,
        color: colors.textPrimary,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helperText,
        errorText: errorText,
        filled: filled,
        fillColor: enabled ? colors.inputBackground : colors.disabled,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        prefix: prefix,
        suffix: suffix,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(
              horizontal: spacing.md,
              vertical: spacing.md,
            ),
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
            width: sizing.focusBorderWidth,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius.md),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius.md),
          borderSide: BorderSide(
            color: colors.error,
            width: sizing.focusBorderWidth,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius.md),
          borderSide: BorderSide(color: colors.border.withValues(alpha: 0.5)),
        ),
        labelStyle: TextStyle(
          color: colors.textSecondary,
          fontFamily: theme.typography.fontFamily,
        ),
        hintStyle: TextStyle(
          color: colors.textDisabled,
          fontFamily: theme.typography.fontFamily,
        ),
        errorStyle: TextStyle(
          color: colors.error,
          fontFamily: theme.typography.fontFamily,
          fontSize: theme.typography.labelSmall,
        ),
        helperStyle: TextStyle(
          color: colors.textSecondary,
          fontFamily: theme.typography.fontFamily,
          fontSize: theme.typography.labelSmall,
        ),
      ),
    );
  }
}

/// Password text field with visibility toggle.
///
/// IMPORTANT: Validator must be provided by caller (from feature module).
/// UI Kit does NOT provide default validators - that's business logic.
class PasswordTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String label;
  final String hint;
  final String? errorText;
  final bool enabled;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final AutovalidateMode? autovalidateMode;

  const PasswordTextField({
    super.key,
    this.controller,
    required this.label,
    required this.hint,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
    required this.validator,
    this.focusNode,
    this.autovalidateMode,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return AppTextField(
      controller: widget.controller,
      label: widget.label,
      hint: widget.hint,
      errorText: widget.errorText,
      enabled: widget.enabled,
      obscureText: _obscureText,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      validator: widget.validator,
      focusNode: widget.focusNode,
      autovalidateMode: widget.autovalidateMode,
      prefixIcon: const Icon(Icons.lock_outlined),
      suffixIcon: Semantics(
        label: _obscureText ? 'Show password' : 'Hide password',
        child: IconButton(
          icon: Icon(
            _obscureText
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: theme.colors.textSecondary,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
      ),
    );
  }
}
