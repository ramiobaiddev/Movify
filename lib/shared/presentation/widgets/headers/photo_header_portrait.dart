import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Rounded foreground portrait frame for [PhotoHeader], with an optional
/// bottom-right [overlay] (e.g. a play trailer button).
class PhotoHeaderPortrait extends StatelessWidget {
  const PhotoHeaderPortrait({
    super.key,
    required this.imageUrl,
    required this.width,
    required this.height,
    this.fallback,
    this.overlay,
  });

  final String? imageUrl;
  final double width;
  final double height;
  final Widget? fallback;
  final Widget? overlay;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    final overlayWidget = overlay;

    return ClipRRect(
      borderRadius: BorderRadius.circular(Radii.lg),
      child: SizedBox(
        width: width,
        height: height,
        child: ColoredBox(
          color: context.colors.surfacePlaceholderImage,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (url == null)
                Center(child: fallback)
              else
                CachedNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => Center(child: fallback),
                ),
              if (overlayWidget != null)
                Positioned(
                  right: Space.sm,
                  bottom: Space.sm,
                  child: overlayWidget,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
