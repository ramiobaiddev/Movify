import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Moves [child] more slowly than the scroll, and stretches it when the list
/// is pulled past its top (iOS bounce). It only repaints the transform on
/// scroll; [child] itself is built once.
///
/// Place it inside the scrollable whose offset it should follow. With reduced
/// motion, or outside a scrollable, [child] is shown as it is.
class ParallaxBackdrop extends StatelessWidget {
  const ParallaxBackdrop({
    super.key,
    required this.child,
    required this.height,
  });

  final Widget child;

  /// Height of the area the backdrop covers, used to scale the stretch.
  final double height;

  /// How much slower than the scroll the backdrop moves (0 = not at all).
  static const double _rate = 0.4;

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
        final offset = position.hasPixels ? position.pixels : 0.0;
        if (offset < 0) {
          return Transform.scale(
            scale: 1 + (-offset / height),
            alignment: Alignment.topCenter,
            child: child,
          );
        }

        return Transform.translate(
          offset: Offset(0, offset * _rate),
          child: child,
        );
      },
    );
  }
}
