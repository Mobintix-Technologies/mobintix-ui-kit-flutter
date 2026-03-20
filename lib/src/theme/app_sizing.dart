import 'package:equatable/equatable.dart';

/// Dimension tokens for consistent widget sizing.
///
/// Centralises magic numbers so every widget reads from a single source.
class AppSizing extends Equatable {
  // Button heights (all >= 48 dp for a11y tap targets)
  final double buttonHeightSm;
  final double buttonHeightMd;
  final double buttonHeightLg;

  // Icon sizes
  final double iconXs;
  final double iconSm;
  final double iconMd;
  final double iconLg;

  // Avatar sizes
  final double avatarSm;
  final double avatarMd;
  final double avatarLg;
  final double avatarXl;

  // Misc
  final double minTapTarget;
  final double dialogMaxWidth;
  final double focusBorderWidth;
  final double dragHandleWidth;
  final double dragHandleHeight;

  const AppSizing({
    this.buttonHeightSm = 48,
    this.buttonHeightMd = 48,
    this.buttonHeightLg = 56,
    this.iconXs = 16,
    this.iconSm = 20,
    this.iconMd = 24,
    this.iconLg = 32,
    this.avatarSm = 32,
    this.avatarMd = 40,
    this.avatarLg = 56,
    this.avatarXl = 80,
    this.minTapTarget = 48,
    this.dialogMaxWidth = 480,
    this.focusBorderWidth = 2,
    this.dragHandleWidth = 40,
    this.dragHandleHeight = 4,
  });

  factory AppSizing.defaultSizing() {
    return const AppSizing();
  }

  factory AppSizing.fromJson(Map<String, dynamic> json) {
    final base = AppSizing.defaultSizing();
    return AppSizing(
      buttonHeightSm:
          (json['buttonHeightSm'] as num?)?.toDouble() ?? base.buttonHeightSm,
      buttonHeightMd:
          (json['buttonHeightMd'] as num?)?.toDouble() ?? base.buttonHeightMd,
      buttonHeightLg:
          (json['buttonHeightLg'] as num?)?.toDouble() ?? base.buttonHeightLg,
      iconXs: (json['iconXs'] as num?)?.toDouble() ?? base.iconXs,
      iconSm: (json['iconSm'] as num?)?.toDouble() ?? base.iconSm,
      iconMd: (json['iconMd'] as num?)?.toDouble() ?? base.iconMd,
      iconLg: (json['iconLg'] as num?)?.toDouble() ?? base.iconLg,
      avatarSm: (json['avatarSm'] as num?)?.toDouble() ?? base.avatarSm,
      avatarMd: (json['avatarMd'] as num?)?.toDouble() ?? base.avatarMd,
      avatarLg: (json['avatarLg'] as num?)?.toDouble() ?? base.avatarLg,
      avatarXl: (json['avatarXl'] as num?)?.toDouble() ?? base.avatarXl,
      minTapTarget:
          (json['minTapTarget'] as num?)?.toDouble() ?? base.minTapTarget,
      dialogMaxWidth:
          (json['dialogMaxWidth'] as num?)?.toDouble() ?? base.dialogMaxWidth,
      focusBorderWidth: (json['focusBorderWidth'] as num?)?.toDouble() ??
          base.focusBorderWidth,
      dragHandleWidth:
          (json['dragHandleWidth'] as num?)?.toDouble() ?? base.dragHandleWidth,
      dragHandleHeight: (json['dragHandleHeight'] as num?)?.toDouble() ??
          base.dragHandleHeight,
    );
  }

  Map<String, dynamic> toJson() => {
        'buttonHeightSm': buttonHeightSm,
        'buttonHeightMd': buttonHeightMd,
        'buttonHeightLg': buttonHeightLg,
        'iconXs': iconXs,
        'iconSm': iconSm,
        'iconMd': iconMd,
        'iconLg': iconLg,
        'avatarSm': avatarSm,
        'avatarMd': avatarMd,
        'avatarLg': avatarLg,
        'avatarXl': avatarXl,
        'minTapTarget': minTapTarget,
        'dialogMaxWidth': dialogMaxWidth,
        'focusBorderWidth': focusBorderWidth,
        'dragHandleWidth': dragHandleWidth,
        'dragHandleHeight': dragHandleHeight,
      };

  AppSizing copyWith({
    double? buttonHeightSm,
    double? buttonHeightMd,
    double? buttonHeightLg,
    double? iconXs,
    double? iconSm,
    double? iconMd,
    double? iconLg,
    double? avatarSm,
    double? avatarMd,
    double? avatarLg,
    double? avatarXl,
    double? minTapTarget,
    double? dialogMaxWidth,
    double? focusBorderWidth,
    double? dragHandleWidth,
    double? dragHandleHeight,
  }) {
    return AppSizing(
      buttonHeightSm: buttonHeightSm ?? this.buttonHeightSm,
      buttonHeightMd: buttonHeightMd ?? this.buttonHeightMd,
      buttonHeightLg: buttonHeightLg ?? this.buttonHeightLg,
      iconXs: iconXs ?? this.iconXs,
      iconSm: iconSm ?? this.iconSm,
      iconMd: iconMd ?? this.iconMd,
      iconLg: iconLg ?? this.iconLg,
      avatarSm: avatarSm ?? this.avatarSm,
      avatarMd: avatarMd ?? this.avatarMd,
      avatarLg: avatarLg ?? this.avatarLg,
      avatarXl: avatarXl ?? this.avatarXl,
      minTapTarget: minTapTarget ?? this.minTapTarget,
      dialogMaxWidth: dialogMaxWidth ?? this.dialogMaxWidth,
      focusBorderWidth: focusBorderWidth ?? this.focusBorderWidth,
      dragHandleWidth: dragHandleWidth ?? this.dragHandleWidth,
      dragHandleHeight: dragHandleHeight ?? this.dragHandleHeight,
    );
  }

  @override
  List<Object?> get props => [
        buttonHeightSm,
        buttonHeightMd,
        buttonHeightLg,
        iconXs,
        iconSm,
        iconMd,
        iconLg,
        avatarSm,
        avatarMd,
        avatarLg,
        avatarXl,
        minTapTarget,
        dialogMaxWidth,
        focusBorderWidth,
        dragHandleWidth,
        dragHandleHeight,
      ];
}
