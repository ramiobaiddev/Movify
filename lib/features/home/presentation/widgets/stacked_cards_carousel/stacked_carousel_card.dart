import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/poster_card/poster_card_placeholder.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';

/// Single carousel poster card matching Figma node `4:671` (196 x 295 px).
class StackedCarouselCard extends StatelessWidget {
  const StackedCarouselCard({super.key, required this.posterPath});

  final String posterPath;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 196,
    height: 295,
    child: DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Radii.lg),
        border: Border.all(
          color: context.colors.textPrimary.withValues(alpha: 0.15),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Radii.lg),
        child: CachedNetworkImage(
          imageUrl: tmdbImageSize(TmdbImageSize.w500, posterPath),
          fit: BoxFit.cover,
          placeholder: (context, url) => const ColoredBox(
            color: Color(0xFF1E2029),
            child: Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
          errorWidget: (context, url, error) => const PosterCardPlaceholder(),
        ),
      ),
    ),
  );
}
