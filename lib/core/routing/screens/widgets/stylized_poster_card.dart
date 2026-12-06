import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Stylized movie/series poster card used in blocking state illustrations.
///
/// Renders purely with design-system tokens so it never depends on network
/// availability or bundled copyrighted artwork.
class StylizedPosterCard extends StatelessWidget {
  const StylizedPosterCard({
    super.key,
    required this.accentColor,
    this.highlighted = false,
    this.width,
    this.height,
  });

  final Color accentColor;
  final bool highlighted;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Radii.md),
          border: Border.all(
            color: highlighted
                ? colors.primary300
                : colors.textPrimary.withValues(alpha: 0.08),
            width: highlighted ? 1.5 : 1,
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              accentColor.withValues(alpha: highlighted ? 0.55 : 0.34),
              colors.surfaceContainerTonal,
              colors.surfacePrimary,
            ],
            stops: const [0.0, 0.58, 1.0],
          ),
          boxShadow: highlighted
              ? [
                  BoxShadow(
                    color: colors.primaryDefault.withValues(alpha: 0.28),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ]
              : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: FractionallySizedBox(
                    widthFactor: 0.68,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.textPrimary.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              FractionallySizedBox(
                widthFactor: 0.72,
                child: Container(
                  height: 5,
                  decoration: BoxDecoration(
                    color: colors.textPrimary.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(Radii.full),
                  ),
                ),
              ),
              const SizedBox(height: Space.xsm),
              FractionallySizedBox(
                widthFactor: 0.44,
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.textPrimary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(Radii.full),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
