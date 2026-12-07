import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/shelf_row.dart';
import 'package:movify/core/routing/screens/widgets/stylized_poster_card.dart';

/// Responsive shelf of stylized poster cards (3x2 on phones, 4x2 on tablets)
/// with two dashed empty slots and a tilted card being placed.
class RestockingShelfIllustration extends StatelessWidget {
  const RestockingShelfIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth >= 520;
        final columns = isTablet ? 4 : 3;
        const gap = Space.md;
        final cardWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        final cardHeight = cardWidth * 1.44;
        final totalHeight = cardHeight * 2 + gap;

        final topRow = isTablet
            ? [
                ShelfSlot.filled(colors.primary700),
                ShelfSlot.filled(colors.statusWarning),
                const ShelfSlot.empty(),
                ShelfSlot.filled(colors.surfaceContainerTonal),
              ]
            : [
                ShelfSlot.filled(colors.primary700),
                ShelfSlot.filled(colors.statusWarning),
                const ShelfSlot.empty(),
              ];

        final bottomRow = isTablet
            ? [
                ShelfSlot.filled(colors.surfaceContainerTonal),
                const ShelfSlot.empty(),
                ShelfSlot.filled(colors.surfaceError),
                ShelfSlot.filled(colors.primary700),
              ]
            : [
                ShelfSlot.filled(colors.surfaceContainerTonal),
                const ShelfSlot.empty(),
                ShelfSlot.filled(colors.surfaceError),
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
                    accentColor: colors.primaryDefault,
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
