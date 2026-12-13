import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';

/// Small poster at the start of a reminder row.
class ReminderPoster extends StatelessWidget {
  const ReminderPoster({super.key, required this.posterPath});

  final String posterPath;

  @override
  Widget build(BuildContext context) => HairlineFrame(
    borderRadius: Radii.sm,
    child: SizedBox(
      width: 52,
      height: 78,
      child: ColoredBox(
        color: context.colors.surfacePlaceholderImage,
        child: posterPath.isEmpty
            ? null
            : CachedNetworkImage(
                imageUrl: tmdbImageSize(TmdbImageSize.w154, posterPath),
                memCacheWidth: (52 * MediaQuery.devicePixelRatioOf(context))
                    .round(),
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const SizedBox.shrink(),
              ),
      ),
    ),
  );
}
