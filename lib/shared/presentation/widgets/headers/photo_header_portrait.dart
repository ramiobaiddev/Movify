import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/poster_card/poster_card_placeholder.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/headers/image_preview_dialog.dart';

/// Rounded foreground portrait frame for [PhotoHeader], with an optional
/// bottom-right [overlay] (e.g. a play trailer button).
///
/// With a [heroTag] the picture is a [Hero]; the overlay stays out of it so
/// it does not fly along.
class PhotoHeaderPortrait extends StatelessWidget {
  const PhotoHeaderPortrait({
    super.key,
    required this.imageUrl,
    required this.width,
    required this.height,
    this.fallback,
    this.overlay,
    this.heroTag,
  });

  final String? imageUrl;
  final double width;
  final double height;
  final Widget? fallback;
  final Widget? overlay;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    final overlayWidget = overlay;
    final tag = heroTag;

    final frame = ClipRRect(
      borderRadius: BorderRadius.circular(Radii.lg),
      child: url == null
          ? const PosterCardPlaceholder()
          : HairlineFrame(
              child: CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                memCacheWidth: (width * MediaQuery.devicePixelRatioOf(context))
                    .round(),
                fadeInDuration: Motion.short,
                errorWidget: (_, _, _) => const PosterCardPlaceholder(),
              ),
            ),
    );

    final interactiveFrame = url == null
        ? frame
        : GestureDetector(
            onTap: () => showImagePreview(
              context,
              imageUrl: url,
              heroTag: tag,
            ),
            child: frame,
          );

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (tag == null)
            interactiveFrame
          else
            Hero(tag: tag, child: interactiveFrame),
          if (overlayWidget != null)
            Positioned(right: Space.sm, bottom: Space.sm, child: overlayWidget),
        ],
      ),
    );
  }
}
