import 'package:flutter/widgets.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Wraps a tappable and scales it down while it is pressed. With reduced
/// motion the scale is skipped and only the taps remain.
class PressScale extends StatefulWidget {
  const PressScale({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tappable = widget.onTap != null || widget.onLongPress != null;
    final scaled = _pressed && tappable && !Motion.reduced(context);

    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: scaled ? Motion.pressScale : 1,
        duration: Motion.quick,
        curve: Motion.standard,
        child: widget.child,
      ),
    );
  }
}
