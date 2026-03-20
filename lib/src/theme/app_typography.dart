import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

/// Typography configuration for the application theme.
///
/// Supports JSON-driven font configuration for white-label customization.
class AppTypography extends Equatable {
  final String fontFamily;
  final String? displayFontFamily;

  // Font sizes
  final double displayLarge;
  final double displayMedium;
  final double displaySmall;
  final double headlineLarge;
  final double headlineMedium;
  final double headlineSmall;
  final double titleLarge;
  final double titleMedium;
  final double titleSmall;
  final double bodyLarge;
  final double bodyMedium;
  final double bodySmall;
  final double labelLarge;
  final double labelMedium;
  final double labelSmall;

  // Line heights (multipliers)
  final double displayLineHeight;
  final double headlineLineHeight;
  final double bodyLineHeight;
  final double labelLineHeight;

  // Letter spacing
  final double displayLetterSpacing;
  final double headlineLetterSpacing;
  final double bodyLetterSpacing;
  final double labelLetterSpacing;

  const AppTypography({
    required this.fontFamily,
    this.displayFontFamily,
    required this.displayLarge,
    required this.displayMedium,
    required this.displaySmall,
    required this.headlineLarge,
    required this.headlineMedium,
    required this.headlineSmall,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
    required this.displayLineHeight,
    required this.headlineLineHeight,
    required this.bodyLineHeight,
    required this.labelLineHeight,
    required this.displayLetterSpacing,
    required this.headlineLetterSpacing,
    required this.bodyLetterSpacing,
    required this.labelLetterSpacing,
  });

  factory AppTypography.defaultTypography() {
    return const AppTypography(
      fontFamily: 'Inter',
      displayFontFamily: null,

      // Sizes following Material 3 guidelines
      displayLarge: 57,
      displayMedium: 45,
      displaySmall: 36,
      headlineLarge: 32,
      headlineMedium: 28,
      headlineSmall: 24,
      titleLarge: 22,
      titleMedium: 16,
      titleSmall: 14,
      bodyLarge: 16,
      bodyMedium: 14,
      bodySmall: 12,
      labelLarge: 14,
      labelMedium: 12,
      labelSmall: 11,

      // Line heights
      displayLineHeight: 1.12,
      headlineLineHeight: 1.25,
      bodyLineHeight: 1.5,
      labelLineHeight: 1.4,

      // Letter spacing
      displayLetterSpacing: -0.25,
      headlineLetterSpacing: 0,
      bodyLetterSpacing: 0.15,
      labelLetterSpacing: 0.1,
    );
  }

  factory AppTypography.fromJson(Map<String, dynamic> json) {
    final base = AppTypography.defaultTypography();

    return AppTypography(
      fontFamily: json['fontFamily'] as String? ?? base.fontFamily,
      displayFontFamily: json['displayFontFamily'] as String?,
      displayLarge:
          (json['displayLarge'] as num?)?.toDouble() ?? base.displayLarge,
      displayMedium:
          (json['displayMedium'] as num?)?.toDouble() ?? base.displayMedium,
      displaySmall:
          (json['displaySmall'] as num?)?.toDouble() ?? base.displaySmall,
      headlineLarge:
          (json['headlineLarge'] as num?)?.toDouble() ?? base.headlineLarge,
      headlineMedium:
          (json['headlineMedium'] as num?)?.toDouble() ?? base.headlineMedium,
      headlineSmall:
          (json['headlineSmall'] as num?)?.toDouble() ?? base.headlineSmall,
      titleLarge: (json['titleLarge'] as num?)?.toDouble() ?? base.titleLarge,
      titleMedium:
          (json['titleMedium'] as num?)?.toDouble() ?? base.titleMedium,
      titleSmall: (json['titleSmall'] as num?)?.toDouble() ?? base.titleSmall,
      bodyLarge: (json['bodyLarge'] as num?)?.toDouble() ?? base.bodyLarge,
      bodyMedium: (json['bodyMedium'] as num?)?.toDouble() ?? base.bodyMedium,
      bodySmall: (json['bodySmall'] as num?)?.toDouble() ?? base.bodySmall,
      labelLarge: (json['labelLarge'] as num?)?.toDouble() ?? base.labelLarge,
      labelMedium:
          (json['labelMedium'] as num?)?.toDouble() ?? base.labelMedium,
      labelSmall: (json['labelSmall'] as num?)?.toDouble() ?? base.labelSmall,
      displayLineHeight: (json['displayLineHeight'] as num?)?.toDouble() ??
          base.displayLineHeight,
      headlineLineHeight: (json['headlineLineHeight'] as num?)?.toDouble() ??
          base.headlineLineHeight,
      bodyLineHeight:
          (json['bodyLineHeight'] as num?)?.toDouble() ?? base.bodyLineHeight,
      labelLineHeight:
          (json['labelLineHeight'] as num?)?.toDouble() ?? base.labelLineHeight,
      displayLetterSpacing:
          (json['displayLetterSpacing'] as num?)?.toDouble() ??
              base.displayLetterSpacing,
      headlineLetterSpacing:
          (json['headlineLetterSpacing'] as num?)?.toDouble() ??
              base.headlineLetterSpacing,
      bodyLetterSpacing: (json['bodyLetterSpacing'] as num?)?.toDouble() ??
          base.bodyLetterSpacing,
      labelLetterSpacing: (json['labelLetterSpacing'] as num?)?.toDouble() ??
          base.labelLetterSpacing,
    );
  }

  // ── Ready-made TextStyle getters ──────────────────────────────────

  TextStyle get displayLargeStyle => TextStyle(
        fontFamily: displayFontFamily ?? fontFamily,
        fontSize: displayLarge,
        fontWeight: FontWeight.w400,
        height: displayLineHeight,
        letterSpacing: displayLetterSpacing,
      );

  TextStyle get displayMediumStyle => TextStyle(
        fontFamily: displayFontFamily ?? fontFamily,
        fontSize: displayMedium,
        fontWeight: FontWeight.w400,
        height: displayLineHeight,
        letterSpacing: displayLetterSpacing,
      );

  TextStyle get displaySmallStyle => TextStyle(
        fontFamily: displayFontFamily ?? fontFamily,
        fontSize: displaySmall,
        fontWeight: FontWeight.w400,
        height: displayLineHeight,
        letterSpacing: displayLetterSpacing,
      );

  TextStyle get headlineLargeStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: headlineLarge,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
      );

  TextStyle get headlineMediumStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: headlineMedium,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
      );

  TextStyle get headlineSmallStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: headlineSmall,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
      );

  TextStyle get titleLargeStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: titleLarge,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
      );

  TextStyle get titleMediumStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: titleMedium,
        fontWeight: FontWeight.w600,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
      );

  TextStyle get titleSmallStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: titleSmall,
        fontWeight: FontWeight.w600,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
      );

  TextStyle get bodyLargeStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: bodyLarge,
        fontWeight: FontWeight.w400,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
      );

  TextStyle get bodyMediumStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: bodyMedium,
        fontWeight: FontWeight.w400,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
      );

  TextStyle get bodySmallStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: bodySmall,
        fontWeight: FontWeight.w400,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
      );

  TextStyle get labelLargeStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: labelLarge,
        fontWeight: FontWeight.w500,
        height: labelLineHeight,
        letterSpacing: labelLetterSpacing,
      );

  TextStyle get labelMediumStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: labelMedium,
        fontWeight: FontWeight.w500,
        height: labelLineHeight,
        letterSpacing: labelLetterSpacing,
      );

  TextStyle get labelSmallStyle => TextStyle(
        fontFamily: fontFamily,
        fontSize: labelSmall,
        fontWeight: FontWeight.w500,
        height: labelLineHeight,
        letterSpacing: labelLetterSpacing,
      );

  /// Convert to Flutter TextTheme
  TextTheme toTextTheme(Color textColor) {
    final displayFont = displayFontFamily ?? fontFamily;

    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: displayFont,
        fontSize: displayLarge,
        fontWeight: FontWeight.w400,
        height: displayLineHeight,
        letterSpacing: displayLetterSpacing,
        color: textColor,
      ),
      displayMedium: TextStyle(
        fontFamily: displayFont,
        fontSize: displayMedium,
        fontWeight: FontWeight.w400,
        height: displayLineHeight,
        letterSpacing: displayLetterSpacing,
        color: textColor,
      ),
      displaySmall: TextStyle(
        fontFamily: displayFont,
        fontSize: displaySmall,
        fontWeight: FontWeight.w400,
        height: displayLineHeight,
        letterSpacing: displayLetterSpacing,
        color: textColor,
      ),
      headlineLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: headlineLarge,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
        color: textColor,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: headlineMedium,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
        color: textColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: headlineSmall,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
        color: textColor,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: titleLarge,
        fontWeight: FontWeight.w600,
        height: headlineLineHeight,
        letterSpacing: headlineLetterSpacing,
        color: textColor,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: titleMedium,
        fontWeight: FontWeight.w600,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
        color: textColor,
      ),
      titleSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: titleSmall,
        fontWeight: FontWeight.w600,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
        color: textColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: bodyLarge,
        fontWeight: FontWeight.w400,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
        color: textColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: bodyMedium,
        fontWeight: FontWeight.w400,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
        color: textColor,
      ),
      bodySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: bodySmall,
        fontWeight: FontWeight.w400,
        height: bodyLineHeight,
        letterSpacing: bodyLetterSpacing,
        color: textColor,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: labelLarge,
        fontWeight: FontWeight.w500,
        height: labelLineHeight,
        letterSpacing: labelLetterSpacing,
        color: textColor,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: labelMedium,
        fontWeight: FontWeight.w500,
        height: labelLineHeight,
        letterSpacing: labelLetterSpacing,
        color: textColor,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: labelSmall,
        fontWeight: FontWeight.w500,
        height: labelLineHeight,
        letterSpacing: labelLetterSpacing,
        color: textColor,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'fontFamily': fontFamily,
        if (displayFontFamily != null) 'displayFontFamily': displayFontFamily,
        'displayLarge': displayLarge,
        'displayMedium': displayMedium,
        'displaySmall': displaySmall,
        'headlineLarge': headlineLarge,
        'headlineMedium': headlineMedium,
        'headlineSmall': headlineSmall,
        'titleLarge': titleLarge,
        'titleMedium': titleMedium,
        'titleSmall': titleSmall,
        'bodyLarge': bodyLarge,
        'bodyMedium': bodyMedium,
        'bodySmall': bodySmall,
        'labelLarge': labelLarge,
        'labelMedium': labelMedium,
        'labelSmall': labelSmall,
        'displayLineHeight': displayLineHeight,
        'headlineLineHeight': headlineLineHeight,
        'bodyLineHeight': bodyLineHeight,
        'labelLineHeight': labelLineHeight,
        'displayLetterSpacing': displayLetterSpacing,
        'headlineLetterSpacing': headlineLetterSpacing,
        'bodyLetterSpacing': bodyLetterSpacing,
        'labelLetterSpacing': labelLetterSpacing,
      };

  AppTypography copyWith({
    String? fontFamily,
    String? displayFontFamily,
    double? displayLarge,
    double? displayMedium,
    double? displaySmall,
    double? headlineLarge,
    double? headlineMedium,
    double? headlineSmall,
    double? titleLarge,
    double? titleMedium,
    double? titleSmall,
    double? bodyLarge,
    double? bodyMedium,
    double? bodySmall,
    double? labelLarge,
    double? labelMedium,
    double? labelSmall,
    double? displayLineHeight,
    double? headlineLineHeight,
    double? bodyLineHeight,
    double? labelLineHeight,
    double? displayLetterSpacing,
    double? headlineLetterSpacing,
    double? bodyLetterSpacing,
    double? labelLetterSpacing,
  }) {
    return AppTypography(
      fontFamily: fontFamily ?? this.fontFamily,
      displayFontFamily: displayFontFamily ?? this.displayFontFamily,
      displayLarge: displayLarge ?? this.displayLarge,
      displayMedium: displayMedium ?? this.displayMedium,
      displaySmall: displaySmall ?? this.displaySmall,
      headlineLarge: headlineLarge ?? this.headlineLarge,
      headlineMedium: headlineMedium ?? this.headlineMedium,
      headlineSmall: headlineSmall ?? this.headlineSmall,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      titleSmall: titleSmall ?? this.titleSmall,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      labelLarge: labelLarge ?? this.labelLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      labelSmall: labelSmall ?? this.labelSmall,
      displayLineHeight: displayLineHeight ?? this.displayLineHeight,
      headlineLineHeight: headlineLineHeight ?? this.headlineLineHeight,
      bodyLineHeight: bodyLineHeight ?? this.bodyLineHeight,
      labelLineHeight: labelLineHeight ?? this.labelLineHeight,
      displayLetterSpacing: displayLetterSpacing ?? this.displayLetterSpacing,
      headlineLetterSpacing:
          headlineLetterSpacing ?? this.headlineLetterSpacing,
      bodyLetterSpacing: bodyLetterSpacing ?? this.bodyLetterSpacing,
      labelLetterSpacing: labelLetterSpacing ?? this.labelLetterSpacing,
    );
  }

  @override
  List<Object?> get props => [
        fontFamily,
        displayFontFamily,
        displayLarge,
        displayMedium,
        displaySmall,
        headlineLarge,
        headlineMedium,
        headlineSmall,
        titleLarge,
        titleMedium,
        titleSmall,
        bodyLarge,
        bodyMedium,
        bodySmall,
        labelLarge,
        labelMedium,
        labelSmall,
        displayLineHeight,
        headlineLineHeight,
        bodyLineHeight,
        labelLineHeight,
        displayLetterSpacing,
        headlineLetterSpacing,
        bodyLetterSpacing,
        labelLetterSpacing,
      ];
}
