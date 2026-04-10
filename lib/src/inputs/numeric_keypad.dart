import 'package:flutter/material.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

enum KeypadButtonShape {
  roundedRect,
  circle,
  stadium,
  square,
}

class KeypadStyle {
  const KeypadStyle({
    this.buttonShape = KeypadButtonShape.roundedRect,
    this.buttonColor,
    this.digitColor,
    this.iconColor,
    this.buttonRadius,
    this.biometricIcon,
    this.backspaceIcon,
  });

  final KeypadButtonShape buttonShape;
  final Color? buttonColor;
  final Color? digitColor;
  final Color? iconColor;
  final double? buttonRadius;
  final Widget? biometricIcon;
  final Widget? backspaceIcon;
}

class NumericKeypad extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final VoidCallback? onBiometric;
  final Widget? biometricIcon;
  final Widget? backspaceIcon;
  final KeypadStyle style;

  const NumericKeypad({
    super.key,
    required this.onDigit,
    required this.onBackspace,
    this.onBiometric,
    this.biometricIcon,
    this.backspaceIcon,
    this.style = const KeypadStyle(),
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final themeRadius = context.appTheme.radius;

    final buttonHeight = Responsive.value<double>(
      context,
      xs: 56.0,
      md: 60.0,
      lg: 64.0,
    );

    final fontSize = Responsive.value<double>(
      context,
      xs: 24.0,
      md: 26.0,
      lg: 28.0,
    );

    final bgColor =
        style.buttonColor ?? colors.primaryLight.withValues(alpha: 0.15);
    final textColor = style.digitColor ?? colors.primary;
    final icColor = style.iconColor ?? colors.primary;

    BorderRadius borderRadius() {
      switch (style.buttonShape) {
        case KeypadButtonShape.roundedRect:
          return BorderRadius.circular(style.buttonRadius ?? themeRadius.md);
        case KeypadButtonShape.circle:
          return BorderRadius.circular(buttonHeight / 2);
        case KeypadButtonShape.stadium:
          return BorderRadius.circular(buttonHeight);
        case KeypadButtonShape.square:
          return BorderRadius.circular(style.buttonRadius ?? 0);
      }
    }

    final br = borderRadius();

    Widget digitButton(String digit) {
      return Expanded(
        child: Padding(
          padding: EdgeInsets.all(spacing.xs),
          child: _keypadButton(
            borderRadius: br,
            color: bgColor,
            height: buttonHeight,
            onTap: () => onDigit(digit),
            child: Text(
              digit,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
        ),
      );
    }

    Widget actionButton({
      required VoidCallback? onTap,
      required Widget child,
    }) {
      return Expanded(
        child: Padding(
          padding: EdgeInsets.all(spacing.xs),
          child: _keypadButton(
            borderRadius: br,
            color: onTap != null ? bgColor : Colors.transparent,
            height: buttonHeight,
            onTap: onTap,
            child: child,
          ),
        ),
      );
    }

    final resolvedBioIcon = biometricIcon ??
        style.biometricIcon ??
        Icon(Icons.fingerprint, color: icColor, size: fontSize);

    final resolvedBackIcon = backspaceIcon ??
        style.backspaceIcon ??
        Icon(Icons.backspace_outlined, color: icColor, size: fontSize * 0.9);

    final rows = <List<Widget>>[
      [digitButton('1'), digitButton('2'), digitButton('3')],
      [digitButton('4'), digitButton('5'), digitButton('6')],
      [digitButton('7'), digitButton('8'), digitButton('9')],
      [
        actionButton(
          onTap: onBiometric,
          child:
              onBiometric != null ? resolvedBioIcon : const SizedBox.shrink(),
        ),
        digitButton('0'),
        actionButton(
          onTap: onBackspace,
          child: resolvedBackIcon,
        ),
      ],
    ];

    return Semantics(
      label: 'Numeric keypad',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: rows.map((row) => Row(children: row)).toList(),
      ),
    );
  }

  Widget _keypadButton({
    required BorderRadius borderRadius,
    required Color color,
    required double height,
    required VoidCallback? onTap,
    required Widget child,
  }) {
    return Material(
      color: color,
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: SizedBox(
          height: height,
          child: Center(child: child),
        ),
      ),
    );
  }
}
