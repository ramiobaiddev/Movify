import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/poster_card/poster_frame.dart';

/// Cached poster image with a static placeholder, an error state, and an
/// optional [Hero]. Decodes at the size it is shown (not the full TMDB image).
class PosterImage extends StatelessWidget {
  const PosterImage({super.key, required this.imageUrl, this.heroTag});

  final String imageUrl;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Measured once, outside the Hero, so the flight reuses this exact
        // size. Measuring inside the flight changes the size every frame, and
        // each new size is a cache miss that shows the grey placeholder.
        final image = PosterFrame(
          imageUrl: imageUrl,
          memCacheWidth: constraints.maxWidth.isFinite
              ? (constraints.maxWidth * pixelRatio).round()
              : null,
        );

        if (heroTag == null) {
          return image;
        }

        return Hero(
          tag: heroTag!,
          flightShuttleBuilder: (_, _, _, _, _) => image,
          child: image,
        );
      },
    );
  }
}
