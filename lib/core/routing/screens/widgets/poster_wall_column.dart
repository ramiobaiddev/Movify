import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/stylized_poster_card.dart';

/// Vertical column of stylized posters with a staggered vertical offset.
class PosterWallColumn extends StatelessWidget {
  const PosterWallColumn({
    super.key,
    required this.topOffset,
    required this.cardWidth,
    required this.cardHeight,
    required this.accents,
  });

  final double topOffset;
  final double cardWidth;
  final double cardHeight;
  final List<Color> accents;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, topOffset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < accents.length; i++) ...[
            if (i > 0) const SizedBox(height: Space.md),
            StylizedPosterCard(
              accentColor: accents[i],
              width: cardWidth,
              height: cardHeight,
            ),
          ],
        ],
      ),
    );
  }
}
