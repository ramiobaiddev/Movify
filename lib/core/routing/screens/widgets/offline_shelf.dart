import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/dashed_slot.dart';

/// Offline picture: a shelf with nothing on it and a "no signal" badge.
class OfflineShelf extends StatelessWidget {
  const OfflineShelf({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Same ratio as the restocking shelf, so the screen does not jump.
    return AspectRatio(
      aspectRatio: 342 / 312,
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, box) {
            final width = box.maxWidth;
            final gap = width * 15 / 342;
            final rowGap = width * 12 / 342;
            final badge = width * 88 / 342;

            return Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: rowGap,
                  children: [
                    for (var r = 0; r < 2; r++)
                      Row(
                        spacing: gap,
                        children: const [
                          Expanded(child: DashedSlot(opacity: 0.2)),
                          Expanded(child: DashedSlot(opacity: 0.2)),
                          Expanded(child: DashedSlot(opacity: 0.2)),
                        ],
                      ),
                  ],
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.surfaceContainerTonal,
                    border: Border.all(
                      color: colors.textOnImage.withValues(alpha: 0.12),
                    ),
                  ),
                  child: SizedBox.square(
                    dimension: badge,
                    child: Icon(
                      Icons.wifi_off_rounded,
                      size: badge * 0.45,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
