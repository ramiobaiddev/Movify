import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/core/network/api/services/tmdb/tmdb_image_size.dart';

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

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Radii.sm),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: colors.surfaceGenre),
            CachedNetworkImage(
              imageUrl: tmdbImageSize(TmdbImageSize.w500, picture),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => const SizedBox.shrink(),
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
