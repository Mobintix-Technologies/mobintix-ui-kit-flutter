import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Themed search field component.
class SearchField extends StatefulWidget {
  final TextEditingController? controller;
  final String hint;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final VoidCallback? onClear;
  final bool autofocus;
  final FocusNode? focusNode;

  const SearchField({
    super.key,
    this.controller,
    required this.hint,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.autofocus = false,
    this.focusNode,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final TextEditingController _effectiveController;
  bool _ownsController = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _effectiveController = widget.controller!;
    } else {
      _effectiveController = TextEditingController();
      _ownsController = true;
    }
    _effectiveController.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(SearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_onTextChanged);
      if (_ownsController) {
        _effectiveController.dispose();
        _ownsController = false;
      }
      if (widget.controller != null) {
        _effectiveController = widget.controller!;
      } else {
        _effectiveController = TextEditingController();
        _ownsController = true;
      }
      _effectiveController.addListener(_onTextChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onTextChanged);
    if (_ownsController) {
      _effectiveController.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;
    final sizing = theme.sizing;

    return Semantics(
      textField: true,
      label: widget.hint,
      child: TextField(
        controller: _effectiveController,
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        style: TextStyle(
          fontFamily: theme.typography.fontFamily,
          color: colors.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: TextStyle(
            color: colors.textDisabled,
            fontFamily: theme.typography.fontFamily,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: colors.textSecondary,
          ),
          suffixIcon: _effectiveController.text.isNotEmpty
              ? Semantics(
                  label: 'Clear search',
                  child: IconButton(
                    icon: Icon(Icons.clear, color: colors.textSecondary),
                    onPressed: () {
                      _effectiveController.clear();
                      widget.onClear?.call();
                    },
                  ),
                )
              : null,
          filled: true,
          fillColor: colors.inputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius.full),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius.full),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius.full),
            borderSide: BorderSide(
              color: colors.primary,
              width: sizing.focusBorderWidth,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.sm,
          ),
        ),
      ),
    );
  }
}
