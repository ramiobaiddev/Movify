import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/home/presentation/widgets/stacked_cards_carousel/orbit_utlis.dart';

/// Skeleton placeholder for the Hero 3D carousel while trending items load.
class HomeHeroSkeleton extends StatelessWidget {
  const HomeHeroSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final s = deckScale(w);
        final h = deckHeight(w);
        final spacing = deckSpacing(w);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Center card skeleton
            SizedBox(
              height: math.max(h, 295 * s),
              child: Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerTonal,
                    borderRadius: BorderRadius.circular(Radii.lg),
                  ),
                  child: SizedBox(width: 196 * s, height: 295 * s),
                ),
              ),
            ),
            SizedBox(height: spacing),
            // Title skeleton
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surfaceContainerTonal,
                borderRadius: BorderRadius.circular(Radii.sm),
              ),
              child: SizedBox(width: 160 * s, height: 20 * s),
            ),
            SizedBox(height: Space.sm * s),
            // Chips skeleton
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerTonal,
                    borderRadius: BorderRadius.circular(Radii.sm),
                  ),
                  child: SizedBox(width: 70 * s, height: 24 * s),
                ),
                SizedBox(width: Space.sm * s),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerTonal,
                    borderRadius: BorderRadius.circular(Radii.sm),
                  ),
                  child: SizedBox(width: 50 * s, height: 24 * s),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
