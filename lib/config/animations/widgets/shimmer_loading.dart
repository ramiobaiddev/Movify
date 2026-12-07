import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Applies a single repeating shimmer pass over [child], respecting reduced
/// motion preferences.
class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return child;
    }
    final isLight = Theme.of(context).brightness == Brightness.light;
    final highlight = context.colors.textOnImage.withValues(
      alpha: isLight ? 0.65 : 0.25,
    );

    return Animate(
      onPlay: (controller) => controller.repeat(),
      effects: [
        ShimmerEffect(
          duration: const Duration(milliseconds: 1500),
          color: highlight,
        ),
      ],
      child: child,
    );
  }
}
