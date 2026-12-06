import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// A made-up poster: a tinted gradient with a soft disc and two title lines.
/// Stands in for real artwork on the status screens, so they need no images.
class PosterTile extends StatelessWidget {
  const PosterTile({
    super.key,
    required this.index,
    this.aspectRatio = 2 / 3,
    this.border,
  });

  /// Picks the tint. Neighbouring numbers get different colours.
  final int index;
  final double aspectRatio;
  final Border? border;

  /// The two ends of the gradient for tile [index].
  static (Color, Color) tint(AppColors colors, int index) =>
      switch (index % 5) {
        0 => (colors.primary800, colors.primary900),
        1 => (colors.surfacePlaceholderImage, colors.surfacePrimary),
        2 => (colors.statusWarning, colors.surfacePlaceholderImage),
        3 => (colors.primary600, colors.primary900),
        _ => (colors.surfaceError, colors.surfacePlaceholderImage),
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (from, to) = tint(colors, index);
    final ink = colors.textOnImage;

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Radii.lg),
          border: border,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [from, to],
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Radii.lg),
          child: Stack(
            children: [
              Align(
                alignment: const Alignment(0, -0.35),
                child: FractionallySizedBox(
                  widthFactor: 0.72,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ink.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: const Alignment(-0.8, 0.82),
                child: PosterTileLines(color: ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The two short "title" lines at the foot of a [PosterTile].
class PosterTileLines extends StatelessWidget {
  const PosterTileLines({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
    widthFactor: 0.55,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Space.xsm,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(Radii.sm),
          ),
          child: const SizedBox(height: 6, width: double.infinity),
        ),
        FractionallySizedBox(
          widthFactor: 0.6,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(Radii.sm),
            ),
            child: const SizedBox(height: 4, width: double.infinity),
          ),
        ),
      ],
    ),
  );
}
