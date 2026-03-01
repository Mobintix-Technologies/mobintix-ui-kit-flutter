import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../theme/app_colors.dart';
import '../theme/theme_scope.dart';

/// Themed image component with loading and error states.
class AppImage extends StatelessWidget {
  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;
  final BorderRadius? borderRadius;
  final String? semanticLabel;

  const AppImage({
    super.key,
    this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
    this.borderRadius,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;

    if (url == null || url!.isEmpty) {
      return _buildPlaceholder(colors);
    }

    Widget image = CachedNetworkImage(
      imageUrl: url!,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) =>
          placeholder ?? _buildLoadingPlaceholder(colors),
      errorWidget: (context, url, error) =>
          errorWidget ?? _buildErrorPlaceholder(colors),
    );

    if (borderRadius != null) {
      image = ClipRRect(
        borderRadius: borderRadius!,
        child: image,
      );
    }

    if (semanticLabel != null) {
      return Semantics(
        image: true,
        label: semanticLabel,
        child: image,
      );
    }

    return image;
  }

  Widget _buildPlaceholder(AppColors colors) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: colors.inputBackground,
        borderRadius: borderRadius,
      ),
      child: Icon(
        Icons.image_outlined,
        color: colors.textDisabled,
        size: (width ?? 48) * 0.4,
      ),
    );
  }

  Widget _buildLoadingPlaceholder(AppColors colors) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: colors.inputBackground,
        borderRadius: borderRadius,
      ),
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation(colors.primary),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorPlaceholder(AppColors colors) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: colors.inputBackground,
        borderRadius: borderRadius,
      ),
      child: Icon(
        Icons.broken_image_outlined,
        color: colors.textDisabled,
        size: (width ?? 48) * 0.4,
      ),
    );
  }
}
