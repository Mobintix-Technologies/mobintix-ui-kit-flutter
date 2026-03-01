import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/theme_scope.dart';

/// Avatar sizes
enum AvatarSize {
  small,
  medium,
  large,
  xlarge,
}

/// User avatar component.
class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final AvatarSize size;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final bool showBorder;

  const AppAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = AvatarSize.medium,
    this.backgroundColor,
    this.onTap,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final sizing = theme.sizing;

    double dimension;
    double fontSize;

    switch (size) {
      case AvatarSize.small:
        dimension = sizing.avatarSm;
        fontSize = theme.typography.labelSmall;
        break;
      case AvatarSize.medium:
        dimension = sizing.avatarMd;
        fontSize = theme.typography.bodyMedium;
        break;
      case AvatarSize.large:
        dimension = sizing.avatarLg;
        fontSize = theme.typography.titleMedium;
        break;
      case AvatarSize.xlarge:
        dimension = sizing.avatarXl;
        fontSize = theme.typography.headlineSmall;
        break;
    }

    Widget avatar;

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      avatar = CachedNetworkImage(
        imageUrl: imageUrl!,
        width: dimension,
        height: dimension,
        fit: BoxFit.cover,
        placeholder: (context, url) =>
            _buildInitials(context, dimension, fontSize),
        errorWidget: (context, url, error) =>
            _buildInitials(context, dimension, fontSize),
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
            ),
          ),
        ),
      );
    } else {
      avatar = _buildInitials(context, dimension, fontSize);
    }

    Widget result = Container(
      width: dimension,
      height: dimension,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder ? Border.all(color: colors.border, width: 2) : null,
      ),
      child: ClipOval(child: avatar),
    );

    if (onTap != null) {
      result = Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: result,
        ),
      );
    }

    return Semantics(
      label: name != null ? 'Avatar for $name' : 'Avatar',
      image: imageUrl != null && imageUrl!.isNotEmpty,
      button: onTap != null,
      child: result,
    );
  }

  Widget _buildInitials(
      BuildContext context, double dimension, double fontSize) {
    final theme = context.appTheme;
    final initials = _getInitials();
    final bgColor = backgroundColor ?? _getColorFromName(theme.colors);

    return Container(
      width: dimension,
      height: dimension,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontFamily: theme.typography.fontFamily,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  String _getInitials() {
    if (name == null || name!.isEmpty) return '?';

    final parts = name!.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name![0].toUpperCase();
  }

  Color _getColorFromName(AppColors colors) {
    if (name == null || name!.isEmpty) {
      return colors.primary;
    }

    final colorOptions = [
      colors.primary,
      colors.secondary,
      colors.success,
      colors.warning,
      colors.info,
      colors.error,
      colors.primaryLight,
      colors.secondaryLight,
    ];

    final hash = name!.codeUnits.fold(0, (prev, curr) => prev + curr);
    return colorOptions[hash % colorOptions.length];
  }
}

/// Avatar with online status indicator
class StatusAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final AvatarSize size;
  final bool isOnline;

  const StatusAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = AvatarSize.medium,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    double indicatorSize;
    double offset;

    switch (size) {
      case AvatarSize.small:
        indicatorSize = 8;
        offset = 0;
        break;
      case AvatarSize.medium:
        indicatorSize = 10;
        offset = 0;
        break;
      case AvatarSize.large:
        indicatorSize = 12;
        offset = 2;
        break;
      case AvatarSize.xlarge:
        indicatorSize = 16;
        offset = 4;
        break;
    }

    return Semantics(
      label: '${name ?? 'User'}, ${isOnline ? 'online' : 'offline'}',
      child: Stack(
        children: [
          AppAvatar(
            imageUrl: imageUrl,
            name: name,
            size: size,
          ),
          Positioned(
            right: offset,
            bottom: offset,
            child: Container(
              width: indicatorSize,
              height: indicatorSize,
              decoration: BoxDecoration(
                color:
                    isOnline ? theme.colors.success : theme.colors.textDisabled,
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.colors.surface,
                  width: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
