import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/core/details_links.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/common/cast_row.dart';
import 'package:movify/features/details/presentation/widgets/common/information_section.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_player.dart';
import 'package:movify/features/details/presentation/widgets/common/videos_section.dart';
import 'package:movify/features/details/presentation/widgets/details/collection_row.dart';
import 'package:movify/features/details/presentation/widgets/details/details_intro.dart';
import 'package:movify/features/details/presentation/widgets/details/related_sections.dart';
import 'package:movify/features/details/presentation/widgets/details/reviews_section.dart';
import 'package:movify/features/details/presentation/widgets/details/series_episode_sections.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Everything under the header once the details have loaded, in order.
class DetailsBody extends StatelessWidget {
  const DetailsBody({super.key, required this.content});

  final DetailsContent content;

  @override
  Widget build(BuildContext context) {
    final collectionId = content.collectionId;
    final hasEpisodes =
        content.lastEpisode != null || content.seasons.isNotEmpty;
    final local = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DetailsIntro(content: content),
        const SizedBox(height: Space.x2xl),
        // The title block is already on screen while loading, so it stays out
        // of the stagger. The sections below rise in one after another.
        Entrance(
          index: 1,
          child: CastRow(
            title: local.castAndCrew,
            cast: content.cast,
            onTap: (person) => context.openPerson(person.id),
            onTitleTap: () => context.openCastCrew(content.cast),
          ),
        ),
        if (hasEpisodes)
          Entrance(index: 2, child: SeriesEpisodeSections(content: content)),
        const SizedBox(height: Space.x3xl),
        Entrance(
          index: 3,
          child: ReviewsSection(
            reviews: content.reviews,
            onSeeMore: () => context.openReviews(content.reviews),
          ),
        ),
        const SizedBox(height: Space.x3xl),
        if (collectionId != null) ...[
          Entrance(
            index: 4,
            child: CollectionRow(
              collectionId: collectionId,
              movieId: content.id,
            ),
          ),
          const SizedBox(height: Space.x3xl),
        ],
        Entrance(index: 5, child: InformationSection(rows: content.info)),
        const SizedBox(height: Space.x3xl),
        if (content.videos.isNotEmpty) ...[
          Entrance(
            index: 6,
            child: VideosSection(
              videos: content.videos,
              onPlay: (video) => showTrailerPlayer(context, video),
            ),
          ),
          const SizedBox(height: Space.x3xl),
        ],
        Entrance(index: 7, child: RelatedSections(content: content)),
        SizedBox(height: MediaQuery.paddingOf(context).bottom + Space.x3xl),
      ],
    );
  }
}
