import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/dashed_slot.dart';
import 'package:movify/core/routing/screens/widgets/poster_tile.dart';

/// Maintenance picture: a shelf of posters with two empty places, and one
/// poster lifted above its place, being put back.
class RestockingShelf extends StatelessWidget {
  const RestockingShelf({super.key});

  static const _ratio = 104 / 150;
  static const _filled = [(0, 0), (0, 1), (1, 0), (1, 2)];
  static const _empty = [(0, 2), (1, 1)];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // A fixed ratio lets the status screen measure this without asking the
    // LayoutBuilder, which cannot report intrinsic sizes.
    return AspectRatio(
      aspectRatio: 342 / 312,
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, box) {
            final width = box.maxWidth;
            final height = box.maxHeight;
            final cell = width * 104 / 342;
            final gap = width * 15 / 342;
            final tall = cell / _ratio;
            final rowGap = width * 12 / 342;

            return Stack(
              clipBehavior: Clip.none,
              fit: StackFit.expand,
              children: [
                for (final (i, (r, c)) in _filled.indexed)
                  Positioned(
                    left: c * (cell + gap),
                    top: r * (tall + rowGap),
                    width: cell,
                    child: Opacity(
                      opacity: 0.75,
                      child: PosterTile(index: i, aspectRatio: _ratio),
                    ),
                  ),
                for (final (r, c) in _empty)
                  Positioned(
                    left: c * (cell + gap),
                    top: r * (tall + rowGap),
                    width: cell,
                    child: const DashedSlot(),
                  ),
                Positioned(
                  left: width * 0.614 - cell / 2,
                  top: height * 0.596 - tall / 2,
                  width: cell,
                  child: Drift(
                    child: Transform.rotate(
                      angle: 7 * math.pi / 180,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Radii.lg),
                          boxShadow: [
                            BoxShadow(
                              color: colors.surfaceBlurBackground,
                              blurRadius: 26,
                              offset: const Offset(0, 18),
                            ),
                          ],
                        ),
                        child: PosterTile(
                          index: 3,
                          aspectRatio: _ratio,
                          border: Border.all(
                            color: colors.primary400,
                            width: 2,
                          ),
                        ),
                      ),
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
