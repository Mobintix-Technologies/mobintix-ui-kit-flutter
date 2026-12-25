import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// PIN input field for OTP, passcode, etc.
class PinInput extends StatefulWidget {
  final int length;
  final bool obscureText;
  final void Function(String) onCompleted;
  final void Function(String)? onChanged;
  final bool autofocus;
  final String? errorText;
  final TextInputType keyboardType;

  const PinInput({
    super.key,
    this.length = 6,
    this.obscureText = false,
    required this.onCompleted,
    this.onChanged,
    this.autofocus = true,
    this.errorText,
    this.keyboardType = TextInputType.number,
  });

  @override
  State<PinInput> createState() => _PinInputState();
}

class _PinInputState extends State<PinInput> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (index) {
      return FocusNode(
        onKeyEvent: (node, event) => _handleKeyEvent(index, event),
      );
    });
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String get _pin => _controllers.map((c) => c.text).join();

  KeyEventResult _handleKeyEvent(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _focusNodes[index - 1].requestFocus();
      _controllers[index - 1].clear();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _onChanged(int index, String value) {
    if (value.length == 1 && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }

    widget.onChanged?.call(_pin);

    if (_pin.length == widget.length) {
      widget.onCompleted(_pin);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;
    final sizing = theme.sizing;
    final hasError = widget.errorText != null;

    final preferredCellWidth = Responsive.value<double>(
      context,
      xs: sizing.minTapTarget,
      md: sizing.minTapTarget + 4,
      lg: sizing.minTapTarget + 8,
    );
    final cellHeight = Responsive.value<double>(
      context,
      xs: sizing.minTapTarget + 8,
      md: sizing.minTapTarget + 12,
      lg: sizing.minTapTarget + 16,
    );

    return Semantics(
      label: 'PIN input, ${widget.length} digits',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final totalMargin = spacing.xs * 2 * widget.length;
              final maxCellWidth =
                  (constraints.maxWidth - totalMargin) / widget.length;
              final cellWidth = preferredCellWidth.clamp(0.0, maxCellWidth);

              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(widget.length, (index) {
                  return Semantics(
                    label: 'Digit ${index + 1} of ${widget.length}',
                    child: Container(
                      width: cellWidth,
                      height: cellHeight,
                      margin: EdgeInsets.symmetric(horizontal: spacing.xs),
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        autofocus: widget.autofocus && index == 0,
                        textAlign: TextAlign.center,
                        keyboardType: widget.keyboardType,
                        maxLength: 1,
                        obscureText: widget.obscureText,
                        style: TextStyle(
                          fontSize: theme.typography.headlineSmall,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: colors.inputBackground,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(radius.md),
                            borderSide: BorderSide(
                              color: hasError ? colors.error : colors.border,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(radius.md),
                            borderSide: BorderSide(
                              color: hasError ? colors.error : colors.border,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(radius.md),
                            borderSide: BorderSide(
                              color: hasError ? colors.error : colors.primary,
                              width: sizing.focusBorderWidth,
                            ),
                          ),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: (value) => _onChanged(index, value),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
          if (widget.errorText != null)
            Padding(
              padding: EdgeInsets.only(top: spacing.sm),
              child: Text(
                widget.errorText!,
                style: TextStyle(
                  color: colors.error,
                  fontSize: theme.typography.labelSmall,
                ),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }
}
