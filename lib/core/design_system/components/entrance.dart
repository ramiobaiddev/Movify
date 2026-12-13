import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Fades its child in while sliding up subtly, once, when first built.
/// Give list/grid items their [index] to stagger them; items past
/// [Motion.staggerMaxItems] cap at the last stagger delay. Skipped when
/// [animate] is false or under reduced motion.
class Entrance extends StatefulWidget {
  const Entrance({
    super.key,
    required this.child,
    this.index = 0,
    this.animate = true,
    this.initialDelay = Duration.zero,
  });

  final Widget child;
  final int index;
  final bool animate;
  final Duration initialDelay;

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance> {
  // Latch on first mount so parent rebuilds (e.g. setting `_entered = true`)
  // do not cancel an in-flight entrance.
  late final bool _shouldAnimate = widget.animate;

  @override
  Widget build(BuildContext context) {
    if (!_shouldAnimate || Motion.reduced(context)) {
      return widget.child;
    }

    final clampedIndex = widget.index.clamp(0, Motion.staggerMaxItems - 1);
    final delay = widget.initialDelay + Motion.staggerDelay(clampedIndex);

    return widget.child
        .animate(delay: delay)
        .fadeIn(duration: Motion.medium, curve: Motion.enter)
        .slideY(
          begin: 0.08,
          end: 0,
          duration: Motion.medium,
          curve: Motion.enter,
        );
  }
}
