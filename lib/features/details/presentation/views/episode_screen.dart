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
  final _scrollController = ScrollController();

  /// Stepping previous / next changes this in place; no new route.
  late int _number = widget.data.episodeNumber;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _selectEpisode(EpisodeItem episode) {
    setState(() => _number = episode.number);
    if (!_scrollController.hasClients) {
      return;
    }
    if (Motion.reduced(context)) {
      _scrollController.jumpTo(0);
      return;
    }
    _scrollController.animateTo(
      0,
      duration: Motion.medium,
      curve: Motion.enter,
    );
  }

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
            : AppLocalizations.of(context)!.seasonNumber(data.seasonNumber);

        return Scaffold(
          backgroundColor: context.colors.surfacePrimary,
          bottomNavigationBar: current == null
              ? null
              : EpisodeBar(
                  episodes: episodes,
                  current: current,
                  position: position,
                  fallbackStillPath: data.fallbackStillPath,
                  onSelect: _selectEpisode,
                ),
          body: PinnedBarScroll(
            controller: _scrollController,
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
                child: AnimatedSwitcher(
                  duration: Motion.resolve(context, Motion.short),
                  switchInCurve: Motion.enter,
                  switchOutCurve: Motion.exit,
                  layoutBuilder: (currentChild, previousChildren) => Stack(
                    alignment: Alignment.topCenter,
                    children: [...previousChildren, ?currentChild],
                  ),
                  child: current != null
                      ? EpisodeContentBody(
                          key: ValueKey(current.number),
                          episode: current,
                          seriesTitle: data.seriesTitle,
                          seasonTitle: seasonTitle,
                          hasBottomBar: true,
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
                            key: const ValueKey('episode_error'),
                            message: message,
                            onRetry: () => context.read<SeasonCubit>().load(
                              data.tmdbId,
                              data.seasonNumber,
                            ),
                          ),
                          SeasonLoaded() => CenteredStatus(
                            key: const ValueKey('episode_unavailable'),
                            child: Text(
                              AppLocalizations.of(context)!.episodeNotAvailable,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: context.colors.textContrast,
                                  ),
                            ),
                          ),
                          _ => const CenteredStatus(
                            key: ValueKey('episode_loading'),
                          ),
                        },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
