import 'package:material_ui/material_ui.dart';
import 'package:equatable/equatable.dart';

import 'app_colors.dart';
import 'app_durations.dart';
import 'app_sizing.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

/// Main theme class that contains all themed properties.
///
/// This theme is JSON-driven and loaded from:
/// - API endpoint
/// - Local JSON file
/// - Remote config
///
/// Example JSON:
/// ```json
/// {
///   "colors": { "primary": "#6366F1" },
///   "typography": { "fontFamily": "Inter" },
///   "spacing": { "xs": 4, "sm": 8 },
///   "radius": { "sm": 4, "md": 8 },
///   "durations": { "fast": 150, "normal": 300, "slow": 500 },
///   "sizing": { "buttonHeightMd": 48 }
/// }
/// ```
class AppTheme extends Equatable {
  final AppColors colors;
  final AppTypography typography;
  final AppSpacing spacing;
  final AppRadius radius;
  final AppShadows shadows;
  final AppDurations durations;
  final AppSizing sizing;
  final bool isDark;

  const AppTheme({
    required this.colors,
    required this.typography,
    required this.spacing,
    required this.radius,
    required this.shadows,
    required this.durations,
    required this.sizing,
    this.isDark = false,
  });

  /// Default light theme
  factory AppTheme.light() {
    return AppTheme(
      colors: AppColors.light(),
      typography: AppTypography.defaultTypography(),
      spacing: AppSpacing.defaultSpacing(),
      radius: AppRadius.defaultRadius(),
      shadows: AppShadows.defaultShadows(),
      durations: AppDurations.defaultDurations(),
      sizing: AppSizing.defaultSizing(),
      isDark: false,
    );
  }

  /// Default dark theme
  factory AppTheme.dark() {
    return AppTheme(
      colors: AppColors.dark(),
      typography: AppTypography.defaultTypography(),
      spacing: AppSpacing.defaultSpacing(),
      radius: AppRadius.defaultRadius(),
      shadows: AppShadows.darkShadows(),
      durations: AppDurations.defaultDurations(),
      sizing: AppSizing.defaultSizing(),
      isDark: true,
    );
  }

  /// Create from JSON
  factory AppTheme.fromJson(Map<String, dynamic> json) {
    final isDark = json['isDark'] as bool? ?? false;

    return AppTheme(
      colors: json['colors'] != null
          ? AppColors.fromJson(json['colors'] as Map<String, dynamic>)
          : (isDark ? AppColors.dark() : AppColors.light()),
      typography: json['typography'] != null
          ? AppTypography.fromJson(json['typography'] as Map<String, dynamic>)
          : AppTypography.defaultTypography(),
      spacing: json['spacing'] != null
          ? AppSpacing.fromJson(json['spacing'] as Map<String, dynamic>)
          : AppSpacing.defaultSpacing(),
      radius: json['radius'] != null
          ? AppRadius.fromJson(json['radius'] as Map<String, dynamic>)
          : AppRadius.defaultRadius(),
      shadows: json['shadows'] != null
          ? AppShadows.fromJson(json['shadows'] as Map<String, dynamic>)
          : (isDark ? AppShadows.darkShadows() : AppShadows.defaultShadows()),
      durations: json['durations'] != null
          ? AppDurations.fromJson(json['durations'] as Map<String, dynamic>)
          : AppDurations.defaultDurations(),
      sizing: json['sizing'] != null
          ? AppSizing.fromJson(json['sizing'] as Map<String, dynamic>)
          : AppSizing.defaultSizing(),
      isDark: isDark,
    );
  }

  /// Convert to Flutter ThemeData
  ThemeData toThemeData() {
    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      colorScheme: ColorScheme(
        brightness: isDark ? Brightness.dark : Brightness.light,
        primary: colors.primary,
        onPrimary: colors.onPrimary,
        primaryContainer: colors.primaryLight,
        onPrimaryContainer: colors.primaryDark,
        secondary: colors.secondary,
        onSecondary: colors.onSecondary,
        secondaryContainer: colors.secondaryLight,
        onSecondaryContainer: colors.secondaryDark,
        tertiary: colors.info,
        onTertiary: colors.onInfo,
        tertiaryContainer: colors.info.withValues(alpha: isDark ? 0.24 : 0.12),
        onTertiaryContainer: colors.textPrimary,
        error: colors.error,
        onError: colors.onError,
        errorContainer: colors.error.withValues(alpha: isDark ? 0.24 : 0.12),
        onErrorContainer: colors.textPrimary,
        surface: colors.surface,
        onSurface: colors.onSurface,
        surfaceDim: isDark ? colors.background : colors.inputBackground,
        surfaceBright: colors.surface,
        surfaceContainerLowest: colors.background,
        surfaceContainerLow: colors.cardBackground,
        surfaceContainer: colors.cardBackground,
        surfaceContainerHigh: colors.inputBackground,
        surfaceContainerHighest: colors.inputBackground,
        onSurfaceVariant: colors.textSecondary,
        outline: colors.border,
        outlineVariant: colors.divider,
        shadow: colors.shadow,
        scrim: colors.overlay,
        inverseSurface: colors.textPrimary,
        onInverseSurface: colors.textInverse,
        inversePrimary: colors.primaryLight,
        surfaceTint: colors.primary,
      ),
      scaffoldBackgroundColor: colors.background,
      fontFamily: typography.fontFamily,
      textTheme: typography.toTextTheme(colors.textPrimary),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.md),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.lg,
            vertical: spacing.md,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.md),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.lg,
            vertical: spacing.md,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.sm,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.inputBackground,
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
        contentPadding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.md,
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius.lg),
          side: BorderSide(color: colors.border.withValues(alpha: 0.5)),
        ),
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.surface,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.textSecondary,
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: spacing.md,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'isDark': isDark,
    'colors': colors.toJson(),
    'typography': typography.toJson(),
    'spacing': spacing.toJson(),
    'radius': radius.toJson(),
    'durations': durations.toJson(),
    'sizing': sizing.toJson(),
  };

  /// Copy with new values
  AppTheme copyWith({
    AppColors? colors,
    AppTypography? typography,
    AppSpacing? spacing,
    AppRadius? radius,
    AppShadows? shadows,
    AppDurations? durations,
    AppSizing? sizing,
    bool? isDark,
  }) {
    return AppTheme(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
      shadows: shadows ?? this.shadows,
      durations: durations ?? this.durations,
      sizing: sizing ?? this.sizing,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  List<Object?> get props => [
    colors,
    typography,
    spacing,
    radius,
    shadows,
    durations,
    sizing,
    isDark,
  ];
}

/// Border radius values
class AppRadius extends Equatable {
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double full;

  const AppRadius({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.full,
  });

  factory AppRadius.defaultRadius() {
    return const AppRadius(
      xs: 2,
      sm: 4,
      md: 8,
      lg: 12,
      xl: 16,
      xxl: 24,
      full: 9999,
    );
  }

  factory AppRadius.fromJson(Map<String, dynamic> json) {
    return AppRadius(
      xs: (json['xs'] as num?)?.toDouble() ?? 2,
      sm: (json['sm'] as num?)?.toDouble() ?? 4,
      md: (json['md'] as num?)?.toDouble() ?? 8,
      lg: (json['lg'] as num?)?.toDouble() ?? 12,
      xl: (json['xl'] as num?)?.toDouble() ?? 16,
      xxl: (json['xxl'] as num?)?.toDouble() ?? 24,
      full: (json['full'] as num?)?.toDouble() ?? 9999,
    );
  }

  Map<String, dynamic> toJson() => {
    'xs': xs,
    'sm': sm,
    'md': md,
    'lg': lg,
    'xl': xl,
    'xxl': xxl,
    'full': full,
  };

  AppRadius copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? full,
  }) {
    return AppRadius(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      full: full ?? this.full,
    );
  }

  @override
  List<Object?> get props => [xs, sm, md, lg, xl, xxl, full];
}

/// Shadow definitions
class AppShadows extends Equatable {
  final BoxShadow sm;
  final BoxShadow md;
  final BoxShadow lg;
  final BoxShadow xl;

  const AppShadows({
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
  });

  factory AppShadows.defaultShadows() {
    return AppShadows(
      sm: BoxShadow(
        color: Colors.black.withValues(alpha: 0.05),
        blurRadius: 4,
        offset: const Offset(0, 1),
      ),
      md: BoxShadow(
        color: Colors.black.withValues(alpha: 0.1),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
      lg: BoxShadow(
        color: Colors.black.withValues(alpha: 0.15),
        blurRadius: 16,
        offset: const Offset(0, 4),
      ),
      xl: BoxShadow(
        color: Colors.black.withValues(alpha: 0.2),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    );
  }

  factory AppShadows.darkShadows() {
    return AppShadows(
      sm: BoxShadow(
        color: Colors.black.withValues(alpha: 0.3),
        blurRadius: 4,
        offset: const Offset(0, 1),
      ),
      md: BoxShadow(
        color: Colors.black.withValues(alpha: 0.4),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
      lg: BoxShadow(
        color: Colors.black.withValues(alpha: 0.5),
        blurRadius: 16,
        offset: const Offset(0, 4),
      ),
      xl: BoxShadow(
        color: Colors.black.withValues(alpha: 0.6),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    );
  }

  factory AppShadows.fromJson(Map<String, dynamic> json) {
    final isDark = json['isDark'] as bool? ?? false;
    final base = isDark
        ? AppShadows.darkShadows()
        : AppShadows.defaultShadows();
    return AppShadows(
      sm: _parseShadow(json['sm']) ?? base.sm,
      md: _parseShadow(json['md']) ?? base.md,
      lg: _parseShadow(json['lg']) ?? base.lg,
      xl: _parseShadow(json['xl']) ?? base.xl,
    );
  }

  static BoxShadow? _parseShadow(dynamic value) {
    if (value == null || value is! Map<String, dynamic>) return null;
    try {
      final colorVal = value['color'] as int?;
      return BoxShadow(
        color: colorVal != null ? Color(colorVal) : Colors.black26,
        blurRadius: (value['blurRadius'] as num?)?.toDouble() ?? 0,
        spreadRadius: (value['spreadRadius'] as num?)?.toDouble() ?? 0,
        offset: Offset(
          (value['offsetX'] as num?)?.toDouble() ?? 0,
          (value['offsetY'] as num?)?.toDouble() ?? 0,
        ),
      );
    } catch (_) {
      return null;
    }
  }

  @override
  List<Object?> get props => [sm, md, lg, xl];
}
