import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// Countdown timer display.
///
/// ```dart
/// AppCountdownTimer(
///   duration: Duration(minutes: 5),
///   onComplete: () => print('Time up!'),
/// )
/// ```
class AppCountdownTimer extends StatefulWidget {
  final Duration duration;
  final VoidCallback? onComplete;
  final TextStyle? style;
  final String Function(Duration remaining)? formatter;
  final bool autoStart;
  final String? semanticLabel;

  const AppCountdownTimer({
    super.key,
    required this.duration,
    this.onComplete,
    this.style,
    this.formatter,
    this.autoStart = true,
    this.semanticLabel,
  });

  @override
  State<AppCountdownTimer> createState() => AppCountdownTimerState();
}

class AppCountdownTimerState extends State<AppCountdownTimer> {
  late Duration _remaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remaining = widget.duration;
    if (widget.autoStart) start();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remaining.inSeconds <= 0) {
        _timer?.cancel();
        widget.onComplete?.call();
        return;
      }
      setState(() {
        _remaining -= const Duration(seconds: 1);
      });
    });
  }

  void pause() => _timer?.cancel();

  void reset() {
    _timer?.cancel();
    setState(() => _remaining = widget.duration);
  }

  String _format(Duration d) {
    if (widget.formatter != null) return widget.formatter!(d);
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (d.inHours > 0) {
      final hours = d.inHours.toString().padLeft(2, '0');
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;

    final isUrgent = _remaining.inSeconds <= 10;

    return Semantics(
      label: widget.semanticLabel ?? 'Time remaining: ${_format(_remaining)}',
      child: Text(
        _format(_remaining),
        style:
            widget.style ??
            theme.typography.titleLargeStyle.copyWith(
              color: isUrgent ? colors.error : colors.textPrimary,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
      ),
    );
  }
}
