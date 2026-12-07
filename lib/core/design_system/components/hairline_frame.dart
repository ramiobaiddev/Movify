import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';

/// Clips [child] to [borderRadius] and paints a subtle 1px hairline border
/// over its edges so light and dark artwork separates cleanly from the canvas.
class HairlineFrame extends StatelessWidget {
  const HairlineFrame({
    super.key,
    required this.child,
    this.borderRadius = Radii.lg,
  });

  final Widget child;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final radius = BorderRadius.circular(borderRadius);

    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: context.colors.textPrimary.withValues(
            alpha: isLight ? 0.20 : 0.15,
          ),
        ),
      ),
      child: ClipRRect(borderRadius: radius, child: child),
    );
  }
}
