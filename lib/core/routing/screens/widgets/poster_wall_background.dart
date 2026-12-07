import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/poster_wall_column.dart';

/// Tilted multi-column poster wall with a bottom fade into [surfacePrimary].
///
/// Adapts column count to the available width so it fills phones and tablets
/// edge-to-edge.
class PosterWallBackground extends StatelessWidget {
  const PosterWallBackground({super.key});

  static const double _cardWidth = 150;
  static const double _cardHeight = 225;
  static const List<double> _columnOffsets = [0, -70, 30, -40, 15];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    // The tints of the Figma poster wall; each fades to the page colour.
    final accents = [
      colors.primary800,
      colors.surfacePlaceholderImage,
      colors.statusWarning,
      colors.primary600,
      colors.surfaceError,
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columnCount = math.max(
          3,
          (constraints.maxWidth / (_cardWidth + Space.md)).ceil() + 2,
        );
        final wallWidth = columnCount * (_cardWidth + Space.md);
        final wallHeight = constraints.maxHeight + 360;

        return Stack(
          fit: StackFit.expand,
          children: [
            ClipRect(
              child: OverflowBox(
                maxWidth: wallWidth,
                maxHeight: wallHeight,
                alignment: Alignment.topCenter,
                child: Transform.translate(
                  offset: const Offset(0, -80),
                  child: Transform.rotate(
                    angle: -8 * math.pi / 180,
                    child: Opacity(
                      opacity: 0.9,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var col = 0; col < columnCount; col++) ...[
                            if (col > 0) const SizedBox(width: Space.md),
                            PosterWallColumn(
                              topOffset:
                                  _columnOffsets[col % _columnOffsets.length],
                              cardWidth: _cardWidth,
                              cardHeight: _cardHeight,
                              accents: [
                                for (var row = 0; row < 4; row++)
                                  accents[(col * 2 + row) % accents.length],
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.surfacePrimary.withValues(alpha: 0),
                    colors.surfacePrimary.withValues(alpha: 0.55),
                    colors.surfacePrimary,
                  ],
                  stops: const [0.0, 0.5, 0.82],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
