import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/theme_scope.dart';

/// Themed image component with loading and error states.
///
/// Uses Flutter's built-in [Image.network] to avoid platform-limiting
/// dependencies. For caching, wrap with a caching solution in your host app
/// (e.g. `cached_network_image`).
///
/// Accepts an optional [imageBuilder] for full control over how the loaded
/// image is rendered, and an optional [imageProvider] to supply a custom
/// provider (e.g. `CachedNetworkImageProvider`).
class AppImage extends StatelessWidget {
  /// URL of the image to load.
  final String? url;

  /// Fixed width.
  final double? width;

  /// Fixed height.
  final double? height;

  /// How the image should be inscribed into the space.
  final BoxFit fit;

  /// Widget shown while the image loads.
  final Widget? placeholder;

  /// Widget shown when the image fails to load.
  final Widget? errorWidget;

  /// Border radius applied via [ClipRRect].
  final BorderRadius? borderRadius;

  /// Accessibility label for the image.
  final String? semanticLabel;

  /// Optional custom [ImageProvider] (e.g. `CachedNetworkImageProvider`).
  /// When provided, [url] is ignored.
  final ImageProvider? imageProvider;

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
    this.imageProvider,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;

    if (imageProvider == null && (url == null || url!.isEmpty)) {
      return _buildPlaceholder(colors);
    }

    final provider = imageProvider ?? NetworkImage(url!);

    Widget image = Image(
      image: provider,
      width: width,
      height: height,
      fit: fit,
      semanticLabel: semanticLabel,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return placeholder ?? _buildLoadingPlaceholder(colors);
      },
      errorBuilder: (context, error, stackTrace) {
        return errorWidget ?? _buildErrorPlaceholder(colors);
      },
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
