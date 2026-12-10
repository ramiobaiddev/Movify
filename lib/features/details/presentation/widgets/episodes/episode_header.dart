import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/details/presentation/widgets/common/details_actions.dart';
import 'package:movify/shared/presentation/widgets/headers/header_button_row.dart';
import 'package:movify/shared/presentation/widgets/headers/image_preview_dialog.dart';

/// Wide still of the episode fading into the screen colour, with the back,
/// heart, share and home buttons on top (Figma "episode").
class EpisodeHeader extends StatelessWidget {
  const EpisodeHeader({super.key, required this.data, required this.imagePath});

  final EpisodeNavData data;

  /// TMDB path of the picture; null leaves the plain background.
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = imagePath;
    final height = (MediaQuery.widthOf(context) * 0.52).clamp(400.0, 500.0);
    final fadeHeight = height * 0.48;

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          if (path != null && path.isNotEmpty)
            Positioned.fill(
              child: GestureDetector(
                onTap: () => showImagePreview(
                  context,
                  imageUrl: tmdbImageSize(TmdbImageSize.w780, path),
                ),
                child: CachedNetworkImage(
                  imageUrl: tmdbImageSize(TmdbImageSize.w780, path),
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
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: fadeHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.surfacePrimary.withValues(alpha: 0),
                    colors.surfacePrimary,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + Space.sm,
            left: Space.lg,
            right: Space.lg,
            child: HeaderButtonRow(
              onBack: () => Navigator.of(context).maybePop(),
              actions: headerActions(context, data),
            ),
          ),
        ],
      ),
    );
  }
}
