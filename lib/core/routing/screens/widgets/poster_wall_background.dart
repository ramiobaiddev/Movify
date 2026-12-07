import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:movify/core/routing/screens/widgets/poster_wall_column.dart';

/// Tilted multi-column poster wall with a bottom fade into the page background.
class PosterWallBackground extends StatelessWidget {
  const PosterWallBackground({super.key});

  static const double _cardWidth = 150;
  static const double _cardHeight = 225;
  static const double _gap = 12;
  static const Color _surfacePrimary = Color(0xFF1F1D2B);
  static const List<double> _columnOffsets = [0, -70, 30, -40, 15];
  static const List<Color> _accents = [
    Color(0xFF1E3A8A),
    Color(0xFF2B2D3E),
    Color(0xFFFF8700),
    Color(0xFF2563EB),
    Color(0xFFFF7256),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columnCount = math.max(
          3,
          (constraints.maxWidth / (_cardWidth + _gap)).ceil() + 2,
        );
        final wallWidth = columnCount * (_cardWidth + _gap);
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
                            if (col > 0) const SizedBox(width: _gap),
                            PosterWallColumn(
                              topOffset:
                                  _columnOffsets[col % _columnOffsets.length],
                              cardWidth: _cardWidth,
                              cardHeight: _cardHeight,
                              accents: [
                                for (var row = 0; row < 4; row++)
                                  _accents[(col * 2 + row) % _accents.length],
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
                    _surfacePrimary.withValues(alpha: 0),
                    _surfacePrimary.withValues(alpha: 0.55),
                    _surfacePrimary,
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
