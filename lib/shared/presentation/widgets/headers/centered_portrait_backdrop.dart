import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/shared/presentation/widgets/headers/photo_header.dart';

class CenteredPortraitBackdrop extends StatelessWidget {
  const CenteredPortraitBackdrop({super.key, required this.imageUrl});

  static const double _maxWidth = 460;

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final surface = context.colors.surfacePrimary;

    return Center(
      child: SizedBox(
        width: _maxWidth,
        height: PhotoHeader.backdropHeight,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              memCacheWidth:
                  (_maxWidth * MediaQuery.devicePixelRatioOf(context)).round(),
              alignment: Alignment.topCenter,
              errorWidget: (_, _, _) => const SizedBox.shrink(),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    surface,
                    surface.withValues(alpha: 0),
                    surface.withValues(alpha: 0),
                    surface,
                  ],
                  stops: const [0, 0.2, 0.8, 1],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
