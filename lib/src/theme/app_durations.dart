import 'package:equatable/equatable.dart';

/// Animation duration tokens for consistent motion design.
///
/// JSON-configurable. Use [resolvedFast] / [resolvedNormal] / [resolvedSlow]
/// to automatically honour the platform's reduced-motion preference.
class AppDurations extends Equatable {
  final Duration fast;
  final Duration normal;
  final Duration slow;

  const AppDurations({
    this.fast = const Duration(milliseconds: 150),
    this.normal = const Duration(milliseconds: 300),
    this.slow = const Duration(milliseconds: 500),
  });

  factory AppDurations.defaultDurations() {
    return const AppDurations();
  }

  factory AppDurations.fromJson(Map<String, dynamic> json) {
    return AppDurations(
      fast: Duration(milliseconds: (json['fast'] as num?)?.toInt() ?? 150),
      normal: Duration(milliseconds: (json['normal'] as num?)?.toInt() ?? 300),
      slow: Duration(milliseconds: (json['slow'] as num?)?.toInt() ?? 500),
    );
  }

  Map<String, dynamic> toJson() => {
        'fast': fast.inMilliseconds,
        'normal': normal.inMilliseconds,
        'slow': slow.inMilliseconds,
      };

  Duration resolvedFast(bool reduceMotion) =>
      reduceMotion ? Duration.zero : fast;

  Duration resolvedNormal(bool reduceMotion) =>
      reduceMotion ? Duration.zero : normal;

  Duration resolvedSlow(bool reduceMotion) =>
      reduceMotion ? Duration.zero : slow;

  AppDurations copyWith({
    Duration? fast,
    Duration? normal,
    Duration? slow,
  }) {
    return AppDurations(
      fast: fast ?? this.fast,
      normal: normal ?? this.normal,
      slow: slow ?? this.slow,
    );
  }

  @override
  List<Object?> get props => [fast, normal, slow];
}
