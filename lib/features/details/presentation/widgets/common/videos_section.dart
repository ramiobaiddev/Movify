import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/common/video_tile.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

/// Trailers, teasers and clips as thumbnails with their names.
class VideosSection extends StatelessWidget {
  const VideosSection({super.key, required this.videos, required this.onPlay});

  static const double _thumbWidth = 179;
  static const double _thumbHeight = 88;

  final List<VideoItem> videos;
  final ValueChanged<VideoItem> onPlay;

  @override
  Widget build(BuildContext context) {
    if (videos.isEmpty) {
      return const SizedBox.shrink();
    }
    final local = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          child: SectionTitle(local.video),
        ),
        const SizedBox(height: Space.lg),
        SizedBox(
          height: _thumbHeight + Space.sm + 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: Space.lg),
            itemCount: videos.length,
            separatorBuilder: (_, _) => const SizedBox(width: Space.sm),
            itemBuilder: (context, index) => VideoTile(
              video: videos[index],
              onTap: () => onPlay(videos[index]),
            ),
          ),
        ),
      ],
    );
  }
}
