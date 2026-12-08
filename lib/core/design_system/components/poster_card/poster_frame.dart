import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/hairline_frame.dart';
import 'package:movify/core/design_system/components/poster_card/poster_card_placeholder.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// The framed poster picture, decoded at a fixed [memCacheWidth].
///
/// The width is passed in rather than measured here, so the same picture can
/// be shown again (for example in a Hero flight) without asking the image
/// cache for a new size on every frame.
class PosterFrame extends StatelessWidget {
  const PosterFrame({super.key, required this.imageUrl, this.memCacheWidth});

  final String imageUrl;
  final int? memCacheWidth;

  @override
  Widget build(BuildContext context) {
    // A plain colour while loading: a spinner per poster means dozens of
    // running animations in a single row.
    final placeholder = ColoredBox(
      color: context.colors.surfacePlaceholderImage,
    );

    return HairlineFrame(
      child: imageUrl.isEmpty
          ? const PosterCardPlaceholder()
          : CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              memCacheWidth: memCacheWidth,
              fadeInDuration: Motion.short,
              placeholder: (context, url) => placeholder,
              errorWidget: (context, url, error_) =>
                  const PosterCardPlaceholder(),
            ),
    );
  }
}
