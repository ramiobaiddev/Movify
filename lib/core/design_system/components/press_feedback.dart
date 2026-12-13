import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Wraps a tappable and gives tactile press feedback (scale, optional opacity,
/// optional haptic, and optional minimum tap height). With reduced motion,
/// animations are skipped and only taps remain.
class PressFeedback extends StatefulWidget {
  const PressFeedback({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.pressedOpacity = 0.5,
    this.alignment = Alignment.center,
    this.haptic = false,
    this.minHeight,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Optional opacity while pressed (e.g. `0.6` for text links, `0.75` for
  /// pills). When null, no opacity animation is applied.
  final double? pressedOpacity;

  /// Alignment used by [AnimatedScale] (e.g. `AlignmentDirectional.centerStart`
  /// for start-aligned headings).
  final AlignmentGeometry alignment;

  /// Triggers [HapticFeedback.lightImpact] when tapped.
  final bool haptic;

  /// Optional minimum hit-target height (e.g. `44`).
  final double? minHeight;

  @override
  State<PressFeedback> createState() => _PressFeedbackState();
}

class _PressFeedbackState extends State<PressFeedback> {
  static const Duration _minHold = Duration(milliseconds: 90);

  bool _pressed = false;
  DateTime? _pressedAt;
  Timer? _releaseTimer;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  void _handleTapDown() {
    _releaseTimer?.cancel();
    _pressedAt = DateTime.now();
    _setPressed(true);
  }

  void _handleRelease() {
    _releaseTimer?.cancel();
    final started = _pressedAt;
    if (started == null) {
      _pressedAt = DateTime.now();
      _setPressed(true);
      _releaseTimer = Timer(_minHold, () {
        _pressedAt = null;
        if (mounted) {
          _setPressed(false);
        }
      });
      return;
    }

    final elapsed = DateTime.now().difference(started);
    if (elapsed < _minHold) {
      _releaseTimer = Timer(_minHold - elapsed, () {
        _pressedAt = null;
        if (mounted) {
          _setPressed(false);
        }
      });
      return;
    }

    _pressedAt = null;
    _setPressed(false);
  }

  void _handleCancel() {
    _releaseTimer?.cancel();
    _pressedAt = null;
    _setPressed(false);
  }

  @override
  void dispose() {
    _releaseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tappable = widget.onTap != null || widget.onLongPress != null;
    final reduced = Motion.reduced(context);
    final active = _pressed && tappable;
    final duration = Motion.resolve(context, Motion.quick);

    Widget content = AnimatedScale(
      scale: active && !reduced ? Motion.pressScale : 1,
      duration: duration,
      curve: Motion.standard,
      child: widget.child,
    );

    final targetOpacity = widget.pressedOpacity;
    if (targetOpacity != null) {
      content = AnimatedOpacity(
        opacity: active ? targetOpacity : 1,
        duration: duration,
        curve: Motion.standard,
        child: content,
      );
    }

    final minHeight = widget.minHeight;
    if (minHeight != null) {
      content = ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight),
        child: content,
      );
    }

    return GestureDetector(
      onTap: widget.onTap == null
          ? null
          : () {
              _handleRelease();
              if (widget.haptic) {
                HapticFeedback.lightImpact();
              }
              widget.onTap!();
            },
      onLongPress: widget.onLongPress,
      onTapDown: (_) => _handleTapDown(),
      onTapUp: (_) => _handleRelease(),
      onTapCancel: _handleCancel,
      behavior: HitTestBehavior.opaque,
      child: content,
    );
  }
}
