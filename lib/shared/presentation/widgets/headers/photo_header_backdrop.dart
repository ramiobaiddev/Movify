import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/headers/centered_portrait_backdrop.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

/// Full-width header backdrop image with a bottom gradient fade into
/// `surfacePrimary`. The image drifts down slowly as the screen scrolls.
class PhotoHeaderBackdrop extends StatelessWidget {
  const PhotoHeaderBackdrop({
    super.key,
    required this.imageUrl,
    required this.isPortraitBackdrop,
    required this.backdropHeight,
    required this.fadeHeight,
    required this.totalHeight,
  });

  final String? imageUrl;
  final bool isPortraitBackdrop;
  final double backdropHeight;
  final double fadeHeight;
  final double totalHeight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final url = imageUrl;
    final useCenteredFade =
        isPortraitBackdrop && MediaQuery.widthOf(context) >= SizeConfig.tablet;

    return Stack(
      children: [
        if (url != null)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: backdropHeight,
            child: useCenteredFade
                ? CenteredPortraitBackdrop(imageUrl: url)
                : CachedNetworkImage(
                    imageUrl: url,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    memCacheWidth:
                        (MediaQuery.widthOf(context) *
                                MediaQuery.devicePixelRatioOf(context))
                            .round(),
                    fadeInDuration: Motion.short,
                    errorWidget: (_, _, _) => const SizedBox.shrink(),
                  ),
          ),
        Positioned(
          left: 0,
          right: 0,
          top: backdropHeight - fadeHeight,
          bottom: 0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  colors.surfacePrimary.withValues(alpha: 0),
                  colors.surfacePrimary,
                ],
                stops: [
                  0,
                  fadeHeight / (totalHeight - backdropHeight + fadeHeight),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
