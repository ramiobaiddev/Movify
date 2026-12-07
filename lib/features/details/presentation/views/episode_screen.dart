import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/details/presentation/core/details_links.dart';
import 'package:movify/features/details/presentation/core/episode_position.dart';
import 'package:movify/features/details/presentation/cubits/season_cubit/season_cubit.dart';
import 'package:movify/features/details/presentation/cubits/season_cubit/season_state.dart';
import 'package:movify/features/details/presentation/models/season_content.dart';
import 'package:movify/features/details/presentation/views/episode_content_body.dart';
import 'package:movify/features/details/presentation/widgets/common/centered_status.dart';
import 'package:movify/features/details/presentation/widgets/common/content_error.dart';
import 'package:movify/features/details/presentation/widgets/common/pinned_details_bar.dart';
import 'package:movify/features/details/presentation/widgets/episodes/episode_bar.dart';
import 'package:movify/features/details/presentation/widgets/episodes/episode_header.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/pinned_bar_scroll.dart';

/// One episode: still, series link, title, facts, overview, guest stars, and
/// a bar to step to the previous or next episode of the season.
class EpisodeScreen extends StatelessWidget {
  const EpisodeScreen({super.key, required this.data});

  final EpisodeNavData data;

  @override
  Widget build(BuildContext context) => BlocProvider<SeasonCubit>(
    key: ValueKey('episode-${data.tmdbId}-${data.seasonNumber}'),
    create: (_) => getIt<SeasonCubit>()..load(data.tmdbId, data.seasonNumber),
    child: _EpisodeBody(data: data),
  );
}

class _EpisodeBody extends StatefulWidget {
  const _EpisodeBody({required this.data});

  final EpisodeNavData data;

  @override
  State<_EpisodeBody> createState() => _EpisodeBodyState();
}

class _EpisodeBodyState extends State<_EpisodeBody> {
  /// Stepping previous / next changes this in place; no new route.
  late int _number = widget.data.episodeNumber;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return BlocBuilder<SeasonCubit, SeasonState>(
      builder: (context, state) {
        final episodes = state is SeasonLoaded
            ? state.content.episodes
            : const <EpisodeItem>[];
        final position = EpisodePosition(episodes, _number);
        final current = position.current;
        final nav = current == null ? data : data.forEpisode(current);

        final seasonTitle = state is SeasonLoaded
            ? state.content.title
            : 'Season ${data.seasonNumber}';

        return Scaffold(
          backgroundColor: context.colors.surfacePrimary,
          bottomNavigationBar: current == null
              ? null
              : EpisodeBar(
                  episodes: episodes,
                  current: current,
                  position: position,
                  fallbackStillPath: data.fallbackStillPath,
                  onSelect: (episode) =>
                      setState(() => _number = episode.number),
                ),
          body: PinnedBarScroll(
            bar: PinnedDetailsBar(
              title: current?.name ?? nav.barTitle,
              data: nav,
            ),
            slivers: [
              SliverToBoxAdapter(
                child: EpisodeHeader(
                  data: nav,
                  imagePath: data.headerImageFor(current),
                ),
              ),
              SliverToBoxAdapter(
                child: current != null
                    ? EpisodeContentBody(
                        episode: current,
                        seriesTitle: data.seriesTitle,
                        seasonTitle: seasonTitle,
                        reminder: current.airDate == null
                            ? null
                            : Reminder(
                                id: data.tmdbId,
                                contentType: ContentType.series,
                                title: data.seriesTitle ?? '',
                                posterPath:
                                    data.seriesPosterPath ?? data.posterImage,
                                backdropPath: data.backdropImage,
                                releaseDate: current.airDate!,
                                seasonNumber: current.seasonNumber,
                                episodeNumber: current.number,
                              ),
                        onSeries: () => context.openSeries(data),
                        onSeason: () => context.openEpisodeSeason(
                          data,
                          seasonName: seasonTitle,
                        ),
                      )
                    : switch (state) {
                        SeasonError(:final message) => ContentError(
                          message: message,
                          onRetry: () => context.read<SeasonCubit>().load(
                            data.tmdbId,
                            data.seasonNumber,
                          ),
                        ),
                        SeasonLoaded() => CenteredStatus(
                          child: Text(
                            AppLocalizations.of(context)!.episodeNotAvailable,
                          ),
                        ),
                        _ => const CenteredStatus(),
                      },
              ),
            ],
          ),
        );
      },
    );
  }
}
