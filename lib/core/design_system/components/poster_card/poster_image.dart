import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/hairline_frame.dart';
import 'package:movify/core/design_system/components/poster_card/poster_card_placeholder.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Cached poster image with a static placeholder, an error state, and an
/// optional [Hero]. Decodes at the size it is shown (not the full TMDB image).
class PosterImage extends StatelessWidget {
  const PosterImage({super.key, required this.imageUrl, this.heroTag});

  final String imageUrl;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);

    // A plain colour while loading: a spinner per poster means dozens of
    // running animations in a single row.
    final placeholder = ColoredBox(color: colors.surfacePlaceholderImage);

    final image = HairlineFrame(
      child: imageUrl.isEmpty
          ? const PosterCardPlaceholder()
          : LayoutBuilder(
              builder: (context, constraints) => CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                memCacheWidth: constraints.maxWidth.isFinite
                    ? (constraints.maxWidth * pixelRatio).round()
                    : null,
                fadeInDuration: Motion.short,
                placeholder: (context, url) => placeholder,
                errorWidget: (context, url, error_) =>
                    const PosterCardPlaceholder(),
              ),
            ),
    );

    if (heroTag == null) {
      return image;
    }

    return Hero(
      tag: heroTag!,
      // Fly the poster that is already on screen. The Details picture is still
      // decoding when the flight starts, which showed an empty grey frame.
      flightShuttleBuilder: (_, _, _, _, _) => image,
      child: image,
    );
  }
}
