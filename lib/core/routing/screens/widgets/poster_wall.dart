import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/poster_tile.dart';

/// Three columns of made-up posters, tilted, that fade into the page colour
/// towards the bottom. Sits behind the Force update copy.
class PosterWall extends StatelessWidget {
  const PosterWall({super.key});

  static const _tilt = -8 * math.pi / 180;
  static const _columnLift = [0.0, -0.47, 0.2];

  @override
  Widget build(BuildContext context) {
    final surface = context.colors.surfacePrimary;

    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, box) {
          final tile = math.min(box.maxWidth / 2.6, 260.0);
          final gap = Space.md;

          return Stack(
            fit: StackFit.expand,
            children: [
              ClipRect(
                child: OverflowBox(
                  alignment: Alignment.topLeft,
                  minWidth: 0,
                  minHeight: 0,
                  maxWidth: double.infinity,
                  maxHeight: double.infinity,
                  child: Transform.translate(
                    offset: Offset(-tile * 0.33, -tile * 0.6),
                    child: Transform.rotate(
                      angle: _tilt,
                      alignment: Alignment.topLeft,
                      child: Opacity(
                        opacity: 0.9,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: gap,
                          children: [
                            for (var c = 0; c < 3; c++)
                              Transform.translate(
                                offset: Offset(0, _columnLift[c] * tile),
                                child: SizedBox(
                                  width: tile,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: gap,
                                    children: [
                                      for (var r = 0; r < 4; r++)
                                        PosterTile(index: c * 4 + r),
                                    ],
                                  ),
                                ),
                              ),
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
                    stops: const [0, 0.5, 0.82],
                    colors: [
                      surface.withValues(alpha: 0),
                      surface.withValues(alpha: 0.55),
                      surface,
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
