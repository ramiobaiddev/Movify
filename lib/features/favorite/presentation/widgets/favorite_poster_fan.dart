import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/api/services/tmdb/tmdb_image_size.dart';

/// Up to three small posters fanned out, newest in front. A cut-out edge in
/// the card colour keeps them apart.
class FavoritePosterFan extends StatelessWidget {
  const FavoritePosterFan({super.key, required this.posterPaths})
    : assert(posterPaths.length <= 3);

  final List<String> posterPaths;

  static const _posterWidth = 36.0;
  static const _posterHeight = 54.0;
  static const _step = 14.0;
  static const _tilt = 6 * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    final cutOut = context.colors.surfaceBottomSheet;
    final count = posterPaths.length;
    // The middle poster stands straight, the sides lean out and sit lower.
    final middle = (count - 1) / 2;

    return SizedBox(
      width: _posterWidth + _step * (count - 1),
      height: _posterHeight + Space.sm,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (var i = 0; i < count; i++)
            Positioned(
              left: i * _step,
              top: (i - middle).abs() > 0 ? Space.sm : 0,
              child: Transform.rotate(
                angle: (i - middle) * _tilt,
                child: SizedBox(
                  width: _posterWidth,
                  height: _posterHeight,
                  child: DecoratedBox(
                    position: DecorationPosition.foreground,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Radii.xsm),
                      border: Border.all(color: cutOut, width: 1.5),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(Radii.xsm),
                      child: PosterImage(
                        imageUrl: tmdbImageSize(
                          TmdbImageSize.w185,
                          posterPaths[i],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
