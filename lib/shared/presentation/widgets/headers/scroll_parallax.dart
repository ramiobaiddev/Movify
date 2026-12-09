import 'package:flutter/widgets.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Moves [child] down by [factor] of the scroll offset, so it scrolls away
/// slower than the content around it. Does nothing outside a scrollable or
/// with reduced motion.
class ScrollParallax extends StatelessWidget {
  const ScrollParallax({
    super.key,
    required this.child,
    this.factor = 0.35,
    this.maxOffset = 500,
  });

  final Widget child;
  final double factor;
  final double maxOffset;

  @override
  Widget build(BuildContext context) {
    final position = Scrollable.maybeOf(context)?.position;
    if (position == null || Motion.reduced(context)) {
      return child;
    }

    return AnimatedBuilder(
      animation: position,
      child: child,
      builder: (context, child) {
        final pixels = position.hasPixels ? position.pixels : 0.0;
        final clamped = pixels.clamp(0.0, maxOffset);

        return Transform.translate(
          offset: Offset(0, clamped * factor),
          child: child,
        );
      },
    );
  }
}
