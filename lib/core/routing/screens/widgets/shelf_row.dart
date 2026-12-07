import 'package:flutter/material.dart';
import 'package:movify/core/routing/screens/widgets/dashed_poster_slot.dart';
import 'package:movify/core/routing/screens/widgets/stylized_poster_card.dart';

/// Slot descriptor for a single cell in [ShelfRow].
class ShelfSlot {
  const ShelfSlot.filled(this.accentColor) : isEmpty = false;
  const ShelfSlot.empty() : accentColor = null, isEmpty = true;

  final Color? accentColor;
  final bool isEmpty;
}

/// Horizontal row of stylized poster cards and dashed empty slots.
class ShelfRow extends StatelessWidget {
  const ShelfRow({
    super.key,
    required this.slots,
    required this.cardWidth,
    required this.cardHeight,
    required this.gap,
  });

  final List<ShelfSlot> slots;
  final double cardWidth;
  final double cardHeight;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < slots.length; i++) ...[
          if (i > 0) SizedBox(width: gap),
          if (slots[i].isEmpty)
            DashedPosterSlot(width: cardWidth, height: cardHeight)
          else
            StylizedPosterCard(
              accentColor: slots[i].accentColor!,
              width: cardWidth,
              height: cardHeight,
            ),
        ],
      ],
    );
  }
}

