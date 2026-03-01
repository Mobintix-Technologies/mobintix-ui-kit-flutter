import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Text style variants.
enum AppTextStyle {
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
}

/// Themed text widget.
class AppText extends StatelessWidget {
  final String text;
  final AppTextStyle style;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const AppText(
    this.text, {
    super.key,
    this.style = AppTextStyle.bodyMedium,
    this.color,
    this.fontWeight,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  const AppText.displayLarge(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.displayLarge;
  const AppText.displaySmall(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.displaySmall;
  const AppText.headlineLarge(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.headlineLarge;
  const AppText.headlineMedium(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.headlineMedium;
  const AppText.headlineSmall(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.headlineSmall;
  const AppText.titleLarge(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.titleLarge;
  const AppText.titleMedium(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.titleMedium;
  const AppText.bodyLarge(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.bodyLarge;
  const AppText.bodyMedium(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.bodyMedium;
  const AppText.bodySmall(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.bodySmall;
  const AppText.labelLarge(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.labelLarge;
  const AppText.labelSmall(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.labelSmall;
  const AppText.titleSmall(this.text,
      {super.key,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.maxLines,
      this.overflow})
      : style = AppTextStyle.titleSmall;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final typography = theme.typography;
    final colors = theme.colors;

    double fontSize;
    double lineHeight;
    FontWeight defaultWeight;

    switch (style) {
      case AppTextStyle.displayLarge:
        fontSize = typography.displayLarge;
        lineHeight = typography.displayLineHeight;
        defaultWeight = FontWeight.w400;
        break;
      case AppTextStyle.displayMedium:
        fontSize = typography.displayMedium;
        lineHeight = typography.displayLineHeight;
        defaultWeight = FontWeight.w400;
        break;
      case AppTextStyle.displaySmall:
        fontSize = typography.displaySmall;
        lineHeight = typography.displayLineHeight;
        defaultWeight = FontWeight.w400;
        break;
      case AppTextStyle.headlineLarge:
        fontSize = typography.headlineLarge;
        lineHeight = typography.headlineLineHeight;
        defaultWeight = FontWeight.w600;
        break;
      case AppTextStyle.headlineMedium:
        fontSize = typography.headlineMedium;
        lineHeight = typography.headlineLineHeight;
        defaultWeight = FontWeight.w600;
        break;
      case AppTextStyle.headlineSmall:
        fontSize = typography.headlineSmall;
        lineHeight = typography.headlineLineHeight;
        defaultWeight = FontWeight.w600;
        break;
      case AppTextStyle.titleLarge:
        fontSize = typography.titleLarge;
        lineHeight = typography.headlineLineHeight;
        defaultWeight = FontWeight.w600;
        break;
      case AppTextStyle.titleMedium:
        fontSize = typography.titleMedium;
        lineHeight = typography.bodyLineHeight;
        defaultWeight = FontWeight.w600;
        break;
      case AppTextStyle.titleSmall:
        fontSize = typography.titleSmall;
        lineHeight = typography.bodyLineHeight;
        defaultWeight = FontWeight.w600;
        break;
      case AppTextStyle.bodyLarge:
        fontSize = typography.bodyLarge;
        lineHeight = typography.bodyLineHeight;
        defaultWeight = FontWeight.w400;
        break;
      case AppTextStyle.bodyMedium:
        fontSize = typography.bodyMedium;
        lineHeight = typography.bodyLineHeight;
        defaultWeight = FontWeight.w400;
        break;
      case AppTextStyle.bodySmall:
        fontSize = typography.bodySmall;
        lineHeight = typography.bodyLineHeight;
        defaultWeight = FontWeight.w400;
        break;
      case AppTextStyle.labelLarge:
        fontSize = typography.labelLarge;
        lineHeight = typography.labelLineHeight;
        defaultWeight = FontWeight.w500;
        break;
      case AppTextStyle.labelMedium:
        fontSize = typography.labelMedium;
        lineHeight = typography.labelLineHeight;
        defaultWeight = FontWeight.w500;
        break;
      case AppTextStyle.labelSmall:
        fontSize = typography.labelSmall;
        lineHeight = typography.labelLineHeight;
        defaultWeight = FontWeight.w500;
        break;
    }

    return Text(
      text,
      style: TextStyle(
        fontFamily: typography.fontFamily,
        fontSize: fontSize,
        fontWeight: fontWeight ?? defaultWeight,
        height: lineHeight,
        color: color ?? colors.textPrimary,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
