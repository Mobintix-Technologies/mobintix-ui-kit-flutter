import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

/// Color palette for the application theme.
///
/// All colors are configurable via JSON and should be
/// used through the AppTheme instead of hardcoded values.
class AppColors extends Equatable {
  // Brand colors
  final Color primary;
  final Color primaryLight;
  final Color primaryDark;
  final Color onPrimary;

  final Color secondary;
  final Color secondaryLight;
  final Color secondaryDark;
  final Color onSecondary;

  // Semantic colors
  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;
  final Color error;
  final Color onError;
  final Color info;
  final Color onInfo;

  // Background colors
  final Color background;
  final Color surface;
  final Color cardBackground;
  final Color inputBackground;

  // Text colors
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;
  final Color textInverse;

  // UI element colors
  final Color border;
  final Color divider;
  final Color disabled;
  final Color overlay;
  final Color shadow;

  // On-surface colors
  final Color onSurface;
  final Color onBackground;

  const AppColors({
    required this.primary,
    required this.primaryLight,
    required this.primaryDark,
    required this.onPrimary,
    required this.secondary,
    required this.secondaryLight,
    required this.secondaryDark,
    required this.onSecondary,
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
    required this.error,
    required this.onError,
    required this.info,
    required this.onInfo,
    required this.background,
    required this.surface,
    required this.cardBackground,
    required this.inputBackground,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.textInverse,
    required this.border,
    required this.divider,
    required this.disabled,
    required this.overlay,
    required this.shadow,
    required this.onSurface,
    required this.onBackground,
  });

  /// Default light theme colors — Mobintix brand palette (mobintix.com)
  ///
  /// Primary: Vibrant blue from website icons & interactive elements
  /// Secondary: Warm orange from CTA buttons ("Get a Free Consultation")
  factory AppColors.light() {
    return const AppColors(
      primary: Color(0xFF4361EE),
      primaryLight: Color(0xFFEEF2FF),
      primaryDark: Color(0xFF2D3FBE),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFFE8853D),
      secondaryLight: Color(0xFFFEF3E8),
      secondaryDark: Color(0xFFC76B28),
      onSecondary: Color(0xFFFFFFFF),
      success: Color(0xFF22C55E),
      onSuccess: Color(0xFFFFFFFF),
      warning: Color(0xFFF59E0B),
      onWarning: Color(0xFF0F172A),
      error: Color(0xFFEF4444),
      onError: Color(0xFFFFFFFF),
      info: Color(0xFF06B6D4),
      onInfo: Color(0xFFFFFFFF),
      background: Color(0xFFF8FAFC),
      surface: Color(0xFFFFFFFF),
      cardBackground: Color(0xFFFFFFFF),
      inputBackground: Color(0xFFF1F5F9),
      textPrimary: Color(0xFF0F172A),
      textSecondary: Color(0xFF64748B),
      textDisabled: Color(0xFF94A3B8),
      textInverse: Color(0xFFFFFFFF),
      border: Color(0xFFE2E8F0),
      divider: Color(0xFFE2E8F0),
      disabled: Color(0xFFCBD5E1),
      overlay: Color(0x80000000),
      shadow: Color(0x1A0F172A),
      onSurface: Color(0xFF0F172A),
      onBackground: Color(0xFF0F172A),
    );
  }

  /// Default dark theme colors — Mobintix brand palette (mobintix.com)
  factory AppColors.dark() {
    return const AppColors(
      primary: Color(0xFF818CF8),
      primaryLight: Color(0xFF1E293B),
      primaryDark: Color(0xFF4361EE),
      onPrimary: Color(0xFF0F172A),
      secondary: Color(0xFFFBBF6A),
      secondaryLight: Color(0xFF2D1F0E),
      secondaryDark: Color(0xFFE8853D),
      onSecondary: Color(0xFF0F172A),
      success: Color(0xFF4ADE80),
      onSuccess: Color(0xFF0F172A),
      warning: Color(0xFFFBBF24),
      onWarning: Color(0xFF0F172A),
      error: Color(0xFFF87171),
      onError: Color(0xFF7F1D1D),
      info: Color(0xFF67E8F9),
      onInfo: Color(0xFF0F172A),
      background: Color(0xFF0F172A),
      surface: Color(0xFF1E293B),
      cardBackground: Color(0xFF1E293B),
      inputBackground: Color(0xFF334155),
      textPrimary: Color(0xFFF8FAFC),
      textSecondary: Color(0xFF94A3B8),
      textDisabled: Color(0xFF475569),
      textInverse: Color(0xFF0F172A),
      border: Color(0xFF334155),
      divider: Color(0xFF1E293B),
      disabled: Color(0xFF475569),
      overlay: Color(0xB3000000),
      shadow: Color(0x4D000000),
      onSurface: Color(0xFFF8FAFC),
      onBackground: Color(0xFFF8FAFC),
    );
  }

  /// Create from JSON
  factory AppColors.fromJson(Map<String, dynamic> json) {
    final base = json['isDark'] == true ? AppColors.dark() : AppColors.light();

    return AppColors(
      primary: _parseColor(json['primary']) ?? base.primary,
      primaryLight: _parseColor(json['primaryLight']) ?? base.primaryLight,
      primaryDark: _parseColor(json['primaryDark']) ?? base.primaryDark,
      onPrimary: _parseColor(json['onPrimary']) ?? base.onPrimary,
      secondary: _parseColor(json['secondary']) ?? base.secondary,
      secondaryLight:
          _parseColor(json['secondaryLight']) ?? base.secondaryLight,
      secondaryDark: _parseColor(json['secondaryDark']) ?? base.secondaryDark,
      onSecondary: _parseColor(json['onSecondary']) ?? base.onSecondary,
      success: _parseColor(json['success']) ?? base.success,
      onSuccess: _parseColor(json['onSuccess']) ?? base.onSuccess,
      warning: _parseColor(json['warning']) ?? base.warning,
      onWarning: _parseColor(json['onWarning']) ?? base.onWarning,
      error: _parseColor(json['error']) ?? base.error,
      onError: _parseColor(json['onError']) ?? base.onError,
      info: _parseColor(json['info']) ?? base.info,
      onInfo: _parseColor(json['onInfo']) ?? base.onInfo,
      background: _parseColor(json['background']) ?? base.background,
      surface: _parseColor(json['surface']) ?? base.surface,
      cardBackground:
          _parseColor(json['cardBackground']) ?? base.cardBackground,
      inputBackground:
          _parseColor(json['inputBackground']) ?? base.inputBackground,
      textPrimary: _parseColor(json['textPrimary']) ?? base.textPrimary,
      textSecondary: _parseColor(json['textSecondary']) ?? base.textSecondary,
      textDisabled: _parseColor(json['textDisabled']) ?? base.textDisabled,
      textInverse: _parseColor(json['textInverse']) ?? base.textInverse,
      border: _parseColor(json['border']) ?? base.border,
      divider: _parseColor(json['divider']) ?? base.divider,
      disabled: _parseColor(json['disabled']) ?? base.disabled,
      overlay: _parseColor(json['overlay']) ?? base.overlay,
      shadow: _parseColor(json['shadow']) ?? base.shadow,
      onSurface: _parseColor(json['onSurface']) ?? base.onSurface,
      onBackground: _parseColor(json['onBackground']) ?? base.onBackground,
    );
  }

  /// Parse hex color string to Color
  static Color? _parseColor(dynamic value) {
    if (value == null) return null;
    if (value is Color) return value;
    if (value is! String) return null;

    String hex = value.replaceAll('#', '');

    if (hex.length == 3) {
      hex = hex.split('').map((c) => '$c$c').join();
    }

    if (hex.length == 6) {
      hex = 'FF$hex';
    }

    try {
      return Color(int.parse(hex, radix: 16));
    } catch (_) {
      return null;
    }
  }

  static String _colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}';
  }

  Map<String, dynamic> toJson() => {
        'primary': _colorToHex(primary),
        'primaryLight': _colorToHex(primaryLight),
        'primaryDark': _colorToHex(primaryDark),
        'onPrimary': _colorToHex(onPrimary),
        'secondary': _colorToHex(secondary),
        'secondaryLight': _colorToHex(secondaryLight),
        'secondaryDark': _colorToHex(secondaryDark),
        'onSecondary': _colorToHex(onSecondary),
        'success': _colorToHex(success),
        'onSuccess': _colorToHex(onSuccess),
        'warning': _colorToHex(warning),
        'onWarning': _colorToHex(onWarning),
        'error': _colorToHex(error),
        'onError': _colorToHex(onError),
        'info': _colorToHex(info),
        'onInfo': _colorToHex(onInfo),
        'background': _colorToHex(background),
        'surface': _colorToHex(surface),
        'cardBackground': _colorToHex(cardBackground),
        'inputBackground': _colorToHex(inputBackground),
        'textPrimary': _colorToHex(textPrimary),
        'textSecondary': _colorToHex(textSecondary),
        'textDisabled': _colorToHex(textDisabled),
        'textInverse': _colorToHex(textInverse),
        'border': _colorToHex(border),
        'divider': _colorToHex(divider),
        'disabled': _colorToHex(disabled),
        'overlay': _colorToHex(overlay),
        'shadow': _colorToHex(shadow),
        'onSurface': _colorToHex(onSurface),
        'onBackground': _colorToHex(onBackground),
      };

  AppColors copyWith({
    Color? primary,
    Color? primaryLight,
    Color? primaryDark,
    Color? onPrimary,
    Color? secondary,
    Color? secondaryLight,
    Color? secondaryDark,
    Color? onSecondary,
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
    Color? error,
    Color? onError,
    Color? info,
    Color? onInfo,
    Color? background,
    Color? surface,
    Color? cardBackground,
    Color? inputBackground,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? textInverse,
    Color? border,
    Color? divider,
    Color? disabled,
    Color? overlay,
    Color? shadow,
    Color? onSurface,
    Color? onBackground,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      primaryLight: primaryLight ?? this.primaryLight,
      primaryDark: primaryDark ?? this.primaryDark,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      secondaryLight: secondaryLight ?? this.secondaryLight,
      secondaryDark: secondaryDark ?? this.secondaryDark,
      onSecondary: onSecondary ?? this.onSecondary,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      cardBackground: cardBackground ?? this.cardBackground,
      inputBackground: inputBackground ?? this.inputBackground,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      textInverse: textInverse ?? this.textInverse,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      disabled: disabled ?? this.disabled,
      overlay: overlay ?? this.overlay,
      shadow: shadow ?? this.shadow,
      onSurface: onSurface ?? this.onSurface,
      onBackground: onBackground ?? this.onBackground,
    );
  }

  @override
  List<Object?> get props => [
        primary,
        primaryLight,
        primaryDark,
        onPrimary,
        secondary,
        secondaryLight,
        secondaryDark,
        onSecondary,
        success,
        onSuccess,
        warning,
        onWarning,
        error,
        onError,
        info,
        onInfo,
        background,
        surface,
        cardBackground,
        inputBackground,
        textPrimary,
        textSecondary,
        textDisabled,
        textInverse,
        border,
        divider,
        disabled,
        overlay,
        shadow,
        onSurface,
        onBackground,
      ];
}
