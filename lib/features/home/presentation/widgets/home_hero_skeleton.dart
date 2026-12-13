import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movify/config/animations/widgets/shimmer_loading.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/home/presentation/widgets/skeleton_deck_card.dart';
import 'package:movify/features/home/presentation/widgets/skeleton_pill.dart';
import 'package:movify/features/home/presentation/widgets/stacked_cards_carousel/orbit_utlis.dart';

/// Skeleton placeholder for the Hero 3D carousel while trending items load,
/// matching the 3-card fanned silhouette and 3 metadata pills.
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

        return ShimmerLoading(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: math.max(h, 295 * s),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SkeletonDeckCard(slot: -1, width: w),
                    SkeletonDeckCard(slot: 1, width: w),
                    SkeletonDeckCard(slot: 0, width: w),
                  ],
                ),
              ),
              SizedBox(height: spacing),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surfaceContainerTonal,
                  borderRadius: BorderRadius.circular(Radii.sm),
                ),
                child: SizedBox(width: 160 * s, height: 20 * s),
              ),
              SizedBox(height: Space.sm * s),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SkeletonPill(width: 72 * s, height: 24 * s),
                  SizedBox(width: Space.sm * s),
                  SkeletonPill(width: 52 * s, height: 24 * s),
                  SizedBox(width: Space.sm * s),
                  SkeletonPill(width: 56 * s, height: 24 * s),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
