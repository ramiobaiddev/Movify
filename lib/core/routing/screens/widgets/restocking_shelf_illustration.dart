import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:movify/core/routing/screens/widgets/shelf_row.dart';
import 'package:movify/core/routing/screens/widgets/stylized_poster_card.dart';

/// Responsive shelf of stylized poster cards (3x2 on phones, 4x2 on tablets)
/// with two dashed empty slots and a tilted card being placed.
class RestockingShelfIllustration extends StatelessWidget {
  const RestockingShelfIllustration({super.key});

  static const Color _primary700 = Color(0xFF1D4ED8);
  static const Color _primaryDefault = Color(0xFF2563EB);
  static const Color _warning = Color(0xFFFF8700);
  static const Color _error = Color(0xFFFF7256);
  static const Color _tonal = Color(0xFF252836);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth >= 520;
        final columns = isTablet ? 4 : 3;
        const gap = 12.0;
        final cardWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        final cardHeight = cardWidth * 1.44;
        final totalHeight = cardHeight * 2 + gap;

        final topRow = isTablet
            ? const [
                ShelfSlot.filled(_primary700),
                ShelfSlot.filled(_warning),
                ShelfSlot.empty(),
                ShelfSlot.filled(_tonal),
              ]
            : const [
                ShelfSlot.filled(_primary700),
                ShelfSlot.filled(_warning),
                ShelfSlot.empty(),
              ];

        final bottomRow = isTablet
            ? const [
                ShelfSlot.filled(_tonal),
                ShelfSlot.empty(),
                ShelfSlot.filled(_error),
                ShelfSlot.filled(_primary700),
              ]
            : const [
                ShelfSlot.filled(_tonal),
                ShelfSlot.empty(),
                ShelfSlot.filled(_error),
              ];

        return SizedBox(
          width: constraints.maxWidth,
          height: totalHeight,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ShelfRow(
                    slots: topRow,
                    cardWidth: cardWidth,
                    cardHeight: cardHeight,
                    gap: gap,
                  ),
                  ShelfRow(
                    slots: bottomRow,
                    cardWidth: cardWidth,
                    cardHeight: cardHeight,
                    gap: gap,
                  ),
                ],
              ),
              Transform.translate(
                offset: Offset(
                  isTablet ? -cardWidth * 0.18 : cardWidth * 0.34,
                  cardHeight * 0.12,
                ),
                child: Transform.rotate(
                  angle: -7 * math.pi / 180,
                  child: StylizedPosterCard(
                    accentColor: _primaryDefault,
                    highlighted: true,
                    width: cardWidth,
                    height: cardHeight,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
