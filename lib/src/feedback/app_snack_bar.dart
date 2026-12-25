import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Snack bar variant for semantic coloring.
enum AppSnackBarVariant { info, success, warning, error }

/// Screen placement for [AppSnackBar].
enum AppSnackBarPosition { topRight, bottom }

/// Themed snackbar helper.
///
/// This is a **static utility** rather than a widget. Call it from any
/// `BuildContext`:
///
/// ```dart
/// AppSnackBar.show(
///   context,
///   message: 'Item saved',
///   variant: AppSnackBarVariant.success,
///   action: SnackBarAction(label: 'UNDO', onPressed: _undo),
/// )
/// ```
///
/// Defaults to [AppSnackBarPosition.topRight] with a content-fitted width
/// (clamped to `maxWidth` so long messages wrap cleanly).
class AppSnackBar {
  AppSnackBar._();

  static OverlayEntry? _activeEntry;

  /// Dismisses the currently visible top-right overlay snackbar, if any.
  static void dismiss() {
    final entry = _activeEntry;
    _activeEntry = null;
    entry?.remove();
  }

  static void show(
    BuildContext context, {
    required String message,
    AppSnackBarVariant variant = AppSnackBarVariant.info,
    AppSnackBarPosition position = AppSnackBarPosition.topRight,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    bool showIcon = true,
    double maxWidth = 420,
  }) {
    final theme = AppThemeScope.of(context);
    final colors = theme.colors;
    final radius = theme.radius;

    Color bgColor;
    Color fgColor;
    IconData icon;

    switch (variant) {
      case AppSnackBarVariant.info:
        bgColor = colors.info;
        fgColor = colors.onInfo;
        icon = Icons.info_outline;
        break;
      case AppSnackBarVariant.success:
        bgColor = colors.success;
        fgColor = colors.onSuccess;
        icon = Icons.check_circle_outline;
        break;
      case AppSnackBarVariant.warning:
        bgColor = colors.warning;
        fgColor = colors.onWarning;
        icon = Icons.warning_amber_rounded;
        break;
      case AppSnackBarVariant.error:
        bgColor = colors.error;
        fgColor = colors.onError;
        icon = Icons.error_outline;
        break;
    }

    if (position == AppSnackBarPosition.bottom) {
      dismiss();
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showIcon) ...[
                  Icon(icon, color: fgColor, size: theme.sizing.iconSm),
                  SizedBox(width: theme.spacing.sm),
                ],
                Flexible(
                  child: Text(
                    message,
                    style: theme.typography.bodyMediumStyle.copyWith(
                      color: fgColor,
                    ),
                  ),
                ),
              ],
            ),
            backgroundColor: bgColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius.md),
            ),
            margin: EdgeInsets.all(theme.spacing.md),
            duration: duration,
            action: action,
          ),
        );
      return;
    }

    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) {
      return;
    }

    final mediaQuery = MediaQuery.of(context);
    final horizontalMargin = theme.spacing.md;
    final verticalMargin = theme.spacing.md;
    // Read insets from the platform view. Scaffold/SafeArea rewrite MediaQuery
    // padding, and some Android shells also report MediaQuery.viewPadding as 0.
    final view = View.of(context);
    final statusBar = view.viewPadding.top / view.devicePixelRatio;
    final topOffset = statusBar + kToolbarHeight + verticalMargin;
    final availableWidth = math.max(
      0.0,
      mediaQuery.size.width - (horizontalMargin * 2),
    );
    final effectiveMaxWidth = math.min(maxWidth, availableWidth);

    dismiss();
    ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _OverlaySnackBar(
        message: message,
        bgColor: bgColor,
        fgColor: fgColor,
        icon: icon,
        showIcon: showIcon,
        iconSize: theme.sizing.iconSm,
        borderRadius: radius.md,
        paddingH: theme.spacing.md,
        paddingV: theme.spacing.sm + 2,
        gap: theme.spacing.sm,
        textStyle: theme.typography.bodyMediumStyle.copyWith(color: fgColor),
        topOffset: topOffset,
        rightOffset: horizontalMargin,
        maxWidth: effectiveMaxWidth,
        duration: duration,
        action: action,
        onDismissed: () {
          if (identical(_activeEntry, entry)) {
            _activeEntry = null;
          }
          if (entry.mounted) {
            entry.remove();
          }
        },
      ),
    );

    _activeEntry = entry;
    overlay.insert(entry);
  }
}

class _OverlaySnackBar extends StatefulWidget {
  final String message;
  final Color bgColor;
  final Color fgColor;
  final IconData icon;
  final bool showIcon;
  final double iconSize;
  final double borderRadius;
  final double paddingH;
  final double paddingV;
  final double gap;
  final TextStyle textStyle;
  final double topOffset;
  final double rightOffset;
  final double maxWidth;
  final Duration duration;
  final SnackBarAction? action;
  final VoidCallback onDismissed;

  const _OverlaySnackBar({
    required this.message,
    required this.bgColor,
    required this.fgColor,
    required this.icon,
    required this.showIcon,
    required this.iconSize,
    required this.borderRadius,
    required this.paddingH,
    required this.paddingV,
    required this.gap,
    required this.textStyle,
    required this.topOffset,
    required this.rightOffset,
    required this.maxWidth,
    required this.duration,
    required this.action,
    required this.onDismissed,
  });

  @override
  State<_OverlaySnackBar> createState() => _OverlaySnackBarState();
}

class _OverlaySnackBarState extends State<_OverlaySnackBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  Timer? _timer;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
      reverseDuration: const Duration(milliseconds: 160),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, -0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
    _timer = Timer(widget.duration, _dismiss);
  }

  Future<void> _dismiss() async {
    if (_isDismissing || !mounted) return;
    _isDismissing = true;
    _timer?.cancel();
    await _controller.reverse();
    if (mounted) {
      widget.onDismissed();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = widget.action;
    final radius = BorderRadius.circular(widget.borderRadius);

    final iconExtent = widget.showIcon ? widget.iconSize + widget.gap : 0.0;
    final actionExtent = action != null ? 72.0 + widget.gap : 0.0;
    final textMaxWidth = math.max(
      0.0,
      widget.maxWidth - (widget.paddingH * 2) - iconExtent - actionExtent,
    );

    return Positioned(
      top: widget.topOffset,
      right: widget.rightOffset,
      child: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: widget.maxWidth),
            child: Material(
              key: const ValueKey('app_snack_bar_surface'),
              color: widget.bgColor,
              elevation: 6,
              borderRadius: radius,
              child: InkWell(
                borderRadius: radius,
                onTap: _dismiss,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: widget.paddingH,
                    vertical: widget.paddingV,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (widget.showIcon) ...[
                        Icon(
                          widget.icon,
                          color: widget.fgColor,
                          size: widget.iconSize,
                        ),
                        SizedBox(width: widget.gap),
                      ],
                      ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: textMaxWidth),
                        child: Text(
                          widget.message,
                          style: widget.textStyle,
                          softWrap: true,
                        ),
                      ),
                      if (action != null) ...[
                        SizedBox(width: widget.gap),
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: action.textColor ?? widget.fgColor,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {
                            action.onPressed();
                            _dismiss();
                          },
                          child: Text(action.label),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
