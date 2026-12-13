import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

class VideoTile extends StatelessWidget {
  const VideoTile({super.key, required this.video, required this.onTap});

  final VideoItem video;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 179,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(Radii.md),
              child: SizedBox(
                height: 88,
                width: double.infinity,
                child: ColoredBox(
                  color: colors.surfaceGenre,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CachedNetworkImage(
                        imageUrl:
                            'https://img.youtube.com/vi/${video.youtubeKey}/mqdefault.jpg',
                        fit: BoxFit.cover,
                        memCacheWidth:
                            (179 * MediaQuery.devicePixelRatioOf(context))
                                .round(),
                        errorWidget: (_, _, _) => const SizedBox.shrink(),
                      ),
                      Center(
                        child: Icon(
                          Icons.play_circle_fill_rounded,
                          size: 32,
                          color: colors.textOnImage,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: Space.sm),
            Text(
              video.name,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: colors.textPrimary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
