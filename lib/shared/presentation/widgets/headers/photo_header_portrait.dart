import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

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
      child: ColoredBox(
        color: context.colors.surfacePlaceholderImage,
        child: url == null
            ? Center(child: fallback)
            : CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => Center(child: fallback),
              ),
      ),
    );

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (tag == null) frame else Hero(tag: tag, child: frame),
          if (overlayWidget != null)
            Positioned(
              right: Space.sm,
              bottom: Space.sm,
              child: overlayWidget,
            ),
        ],
      ),
    );
  }
}
