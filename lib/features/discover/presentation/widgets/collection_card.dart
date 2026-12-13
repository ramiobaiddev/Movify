import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';

class CollectionCard extends StatelessWidget {
  const CollectionCard({
    super.key,
    required this.name,
    required this.picture,
    required this.onTap,
  });

  final String name;
  final String picture;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return PressFeedback(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Radii.sm),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: colors.surfaceGenre),
            LayoutBuilder(
              builder: (context, constraints) => CachedNetworkImage(
                imageUrl: tmdbImageSize(TmdbImageSize.w500, picture),
                fit: BoxFit.cover,
                memCacheWidth: constraints.maxWidth.isFinite
                    ? (constraints.maxWidth *
                              MediaQuery.devicePixelRatioOf(context))
                          .round()
                    : null,
                errorWidget: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
            ColoredBox(
              color: colors.surfaceBlurBackground.withValues(alpha: 0.4),
            ),
            Positioned(
              left: Space.md,
              bottom: Space.sm,
              child: Text(
                name,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(color: colors.textOnImage),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
