import 'package:equatable/equatable.dart';

/// Spacing constants for consistent UI layout.
///
/// JSON-configurable for white-label customization.
class AppSpacing extends Equatable {
  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double xxxl;

  const AppSpacing({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.xxxl,
  });

  factory AppSpacing.defaultSpacing() {
    return const AppSpacing(
      xxs: 2,
      xs: 4,
      sm: 8,
      md: 12,
      lg: 16,
      xl: 24,
      xxl: 32,
      xxxl: 48,
    );
  }

  factory AppSpacing.fromJson(Map<String, dynamic> json) {
    final base = AppSpacing.defaultSpacing();

    return AppSpacing(
      xxs: (json['xxs'] as num?)?.toDouble() ?? base.xxs,
      xs: (json['xs'] as num?)?.toDouble() ?? base.xs,
      sm: (json['sm'] as num?)?.toDouble() ?? base.sm,
      md: (json['md'] as num?)?.toDouble() ?? base.md,
      lg: (json['lg'] as num?)?.toDouble() ?? base.lg,
      xl: (json['xl'] as num?)?.toDouble() ?? base.xl,
      xxl: (json['xxl'] as num?)?.toDouble() ?? base.xxl,
      xxxl: (json['xxxl'] as num?)?.toDouble() ?? base.xxxl,
    );
  }

  Map<String, dynamic> toJson() => {
        'xxs': xxs,
        'xs': xs,
        'sm': sm,
        'md': md,
        'lg': lg,
        'xl': xl,
        'xxl': xxl,
        'xxxl': xxxl,
      };

  /// Get spacing value by name
  double byName(String name) {
    switch (name.toLowerCase()) {
      case 'xxs':
        return xxs;
      case 'xs':
        return xs;
      case 'sm':
        return sm;
      case 'md':
        return md;
      case 'lg':
        return lg;
      case 'xl':
        return xl;
      case 'xxl':
        return xxl;
      case 'xxxl':
        return xxxl;
      default:
        return md;
    }
  }

  AppSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? xxxl,
  }) {
    return AppSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      xxxl: xxxl ?? this.xxxl,
    );
  }

  @override
  List<Object?> get props => [xxs, xs, sm, md, lg, xl, xxl, xxxl];
}
