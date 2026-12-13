import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/details/presentation/core/details_links.dart';
import 'package:movify/features/details/presentation/core/season_neighbours.dart';
import 'package:movify/features/details/presentation/cubits/season_cubit/season_cubit.dart';
import 'package:movify/features/details/presentation/cubits/season_cubit/season_state.dart';
import 'package:movify/features/details/presentation/views/season_view_body.dart';
import 'package:movify/features/details/presentation/widgets/common/content_error.dart';
import 'package:movify/features/details/presentation/widgets/common/details_header.dart';
import 'package:movify/features/details/presentation/widgets/common/pinned_details_bar.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_player.dart';
import 'package:movify/features/details/presentation/widgets/seasons/season_bar.dart';
import 'package:movify/features/details/presentation/widgets/seasons/season_empty_episodes.dart';
import 'package:movify/features/details/presentation/widgets/seasons/season_loading.dart';
import 'package:movify/shared/presentation/widgets/headers/pinned_bar_scroll.dart';

/// One season of a series: header, story, cast, information, episodes, videos.
class SeasonView extends StatelessWidget {
  const SeasonView({super.key, required this.data});

  final SeasonNavData data;

  @override
  Widget build(BuildContext context) => BlocProvider<SeasonCubit>(
    key: ValueKey('season-${data.tmdbId}-${data.seasonNumber}'),
    create: (_) => getIt<SeasonCubit>()..load(data.tmdbId, data.seasonNumber),
    child: _SeasonBody(data: data),
  );
}

class _SeasonBody extends StatefulWidget {
  const _SeasonBody({required this.data});

  final SeasonNavData data;

  @override
  State<_SeasonBody> createState() => _SeasonBodyState();
}

class _SeasonBodyState extends State<_SeasonBody> {
  /// Episodes beyond the first few appear once the person asks for them.
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final neighbours = SeasonNeighbours(data.seasons, data.seasonNumber);

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      bottomNavigationBar: neighbours.hasSeveral
          ? SeasonBar(
              neighbours: neighbours,
              currentNumber: data.seasonNumber,
              onSelect: (season) => context.replaceWithSeason(data, season),
            )
          : null,
      body: BlocBuilder<SeasonCubit, SeasonState>(
        builder: (context, state) {
          final content = state is SeasonLoaded ? state.content : null;
          final trailer = content?.trailer;

          return PinnedBarScroll(
            onRefresh: () =>
                context.read<SeasonCubit>().load(data.tmdbId, data.seasonNumber),
            bar: PinnedDetailsBar(
              title: content?.title ?? data.barTitle,
              data: data,
            ),
            slivers: [
              SliverToBoxAdapter(
                child: DetailsHeader(
                  data: data,
                  onPlayTrailer: trailer == null
                      ? null
                      : () => showTrailerPlayer(context, trailer),
                ),
              ),

              if (content != null)
                SeasonViewBody(
                  content: content,
                  showAll: _showAll,
                  onShowAll: () => setState(() => _showAll = true),
                  fallbackStillPath: data.backdropImage ?? data.posterImage,
                  hasBottomBar: neighbours.hasSeveral,
                  onEpisode: (episode) =>
                      context.openSeasonEpisode(data, episode),
                )
              else if (state is SeasonError)
                SliverToBoxAdapter(
                  child: () {
                    final season = data.seasons
                        .where((s) => s.number == data.seasonNumber)
                        .firstOrNull;
                    final hasNoEpisodes = (season?.episodeCount ?? 0) <= 0;
                    if (hasNoEpisodes) {
                      return SeasonEmptyEpisodes(
                        airDate: season?.airDate ?? data.date,
                      );
                    }
                    return ContentError(
                      message: state.message,
                      onRetry: () => context.read<SeasonCubit>().load(
                        data.tmdbId,
                        data.seasonNumber,
                      ),
                    );
                  }(),
                )
              else
                SliverToBoxAdapter(child: SeasonSkeletonLoading(data: data)),
            ],
          );
        },
      ),
    );
  }
}
