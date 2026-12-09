import 'package:flutter/widgets.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Fades its child in while it rises [Motion.riseOffset], once, when it is
/// first built. Give list items their [index] to stagger them; items at or
/// past [Motion.staggerMaxItems], and everything under reduced motion,
/// appear at once. With [animate] false the child appears at once too, which
/// lets a list keep the same widget tree for items that must not replay.
class Entrance extends StatefulWidget {
  const Entrance({
    super.key,
    required this.child,
    this.index = 0,
    this.animate = true,
  });

  final Widget child;
  final int index;
  final bool animate;

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;
  bool _started = false;
  bool _skip = false;

  @override
  void initState() {
    super.initState();
    final delay = Motion.staggerDelay(widget.index);
    final total = Motion.medium + delay;
    _controller = AnimationController(vsync: this, duration: total);
    _progress = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        delay.inMilliseconds / total.inMilliseconds,
        1,
        curve: Motion.enter,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) {
      return;
    }
    _started = true;
    _skip =
        !widget.animate ||
        widget.index >= Motion.staggerMaxItems ||
        Motion.reduced(context);
    if (_skip) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_skip) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _progress,
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _progress.value,
        child: Transform.translate(
          offset: Offset(0, (1 - _progress.value) * Motion.riseOffset),
          child: child,
        ),
      ),
    );
  }
}
