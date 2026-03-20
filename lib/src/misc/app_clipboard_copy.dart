import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/theme_scope.dart';

/// Tap-to-copy widget with visual feedback.
///
/// ```dart
/// AppClipboardCopy(
///   text: 'REF-12345',
///   label: 'Referral Code',
/// )
/// ```
class AppClipboardCopy extends StatefulWidget {
  final String text;
  final String? label;
  final String? copiedMessage;
  final Widget? child;
  final String? semanticLabel;

  const AppClipboardCopy({
    super.key,
    required this.text,
    this.label,
    this.copiedMessage,
    this.child,
    this.semanticLabel,
  });

  @override
  State<AppClipboardCopy> createState() => _AppClipboardCopyState();
}

class _AppClipboardCopyState extends State<AppClipboardCopy> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.text));
    if (!mounted) return;
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final radius = theme.radius;

    if (widget.child != null) {
      return Semantics(
        label: widget.semanticLabel ?? 'Copy ${widget.label ?? widget.text}',
        child: GestureDetector(
          onTap: _copy,
          child: widget.child,
        ),
      );
    }

    return Semantics(
      label: widget.semanticLabel ?? 'Copy ${widget.label ?? widget.text}',
      child: GestureDetector(
        onTap: _copy,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.sm,
          ),
          decoration: BoxDecoration(
            color: colors.inputBackground,
            borderRadius: BorderRadius.circular(radius.md),
            border: Border.all(color: colors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.label != null) ...[
                Text(
                  widget.label!,
                  style: theme.typography.labelMediumStyle.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                SizedBox(width: spacing.sm),
              ],
              Flexible(
                child: Text(
                  widget.text,
                  style: theme.typography.bodyMediumStyle.copyWith(
                    color: colors.textPrimary,
                    fontFamily: 'monospace',
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: spacing.sm),
              AnimatedSwitcher(
                duration: theme.durations.fast,
                child: _copied
                    ? Icon(
                        Icons.check,
                        key: const ValueKey('check'),
                        size: theme.sizing.iconSm,
                        color: colors.success,
                      )
                    : Icon(
                        Icons.copy_outlined,
                        key: const ValueKey('copy'),
                        size: theme.sizing.iconSm,
                        color: colors.textSecondary,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
