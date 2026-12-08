import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_row_header.dart';
import 'package:movify/features/home/presentation/widgets/rows/poster_row_metrics.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_cubit.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_state.dart';
import 'package:movify/features/recently_viewed/presentation/mappers/open_viewed_title.dart';
import 'package:movify/features/recently_viewed/presentation/mappers/viewed_title_mapper.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/cards/media_poster_card.dart';

/// Home row of titles the user opened. Collapses when there are none.
class RecentlyViewedRow extends StatelessWidget {
  const RecentlyViewedRow({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ViewingHistoryCubit, ViewingHistoryState>(
        builder: (context, state) {
          final items = state.items;
          if (items.isEmpty) {
            return const SizedBox.shrink();
          }
          final title = AppLocalizations.of(context)!.recentlyViewed;

          return Padding(
            padding: const EdgeInsets.only(bottom: Space.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeRowHeader(
                  title: title,
                  onSeeAll: context.openRecentlyViewed,
                ),
                const SizedBox(height: Space.sm),
                SizedBox(
                  height: PosterRowMetrics.height(context),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(width: Space.md),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final heroTag =
                          '$title-${item.contentType.name}-${item.id}';

                      return MediaPosterCard(
                        key: ValueKey(item.key),
                        item: item.toCard(),
                        heroTag: heroTag,
                        onTap: () =>
                            context.openViewedTitle(item, heroTag: heroTag),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      );
}
