import 'package:flutter/material.dart';
import 'package:movify/core/routing/screens/widgets/shelf_row.dart';

/// Maintenance picture when the phone is offline: a shelf with nothing on it
/// and a "no signal" badge on top.
class OfflineShelfIllustration extends StatelessWidget {
  const OfflineShelfIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 520 ? 4 : 3;
        const gap = 12.0;
        final cardWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        final cardHeight = cardWidth * 1.44;
        final row = ShelfRow(
          slots: [for (var i = 0; i < columns; i++) const ShelfSlot.empty()],
          cardWidth: cardWidth,
          cardHeight: cardHeight,
          gap: gap,
        );

        return SizedBox(
          width: constraints.maxWidth,
          height: cardHeight * 2 + gap,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [row, row],
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF252836),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                  ),
                ),
                child: SizedBox.square(
                  dimension: cardWidth * 0.85,
                  child: Icon(
                    Icons.wifi_off_rounded,
                    size: cardWidth * 0.38,
                    color: Colors.white,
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
