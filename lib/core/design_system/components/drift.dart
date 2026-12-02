import 'package:flutter/widgets.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Floats its child up and down slowly, forever. [phase] (0 to 1) offsets
/// where in the swing it starts, so neighbours do not move in step. Stays
/// still under reduced motion.
class Drift extends StatefulWidget {
  const Drift({super.key, required this.child, this.phase = 0});

  final Widget child;
  final double phase;

  @override
  State<Drift> createState() => _DriftState();
}

class _DriftState extends State<Drift> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Motion.ambient,
    value: widget.phase,
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Motion.standard,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started && !Motion.reduced(context)) {
      _started = true;
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _curve,
    child: widget.child,
    builder: (_, child) => Transform.translate(
      offset: Offset(0, (_curve.value * 2 - 1) * Motion.driftDistance),
      child: child,
    ),
  );
}
