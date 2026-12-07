import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/paging/paged_cubit.dart';
import 'package:movify/core/paging/widgets/paged_horizontal_list.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_row_header.dart';
import 'package:movify/features/home/presentation/widgets/rows/poster_row_metrics.dart';
import 'package:movify/features/home/presentation/widgets/rows/poster_row_skeleton.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';
import 'package:movify/shared/presentation/widgets/cards/media_poster_card.dart';
import 'package:movify/shared/presentation/widgets/layout/keep_alive_wrapper.dart';

/// One home row: header + horizontal list of poster cards.
///
/// The row owns a [PagedCubit] built from [fetcher]. To change what it shows
/// (e.g. Movies -> Series), pass a different [queryKey]; the row then builds a
/// fresh cubit and drops the old one.
class HomePosterRow extends StatelessWidget {
  const HomePosterRow({
    super.key,
    required this.title,
    required this.fetcher,
    required this.queryKey,
    required this.onItemTap,
    this.onSeeAll,
    this.kindLabel,
    this.onKindTap,
  });

  final String title;
  final PageFetcher<CardDisplayModel> fetcher;
  final Object queryKey;

  /// Receives the tapped item and the hero tag of its poster.
  final void Function(CardDisplayModel item, String heroTag) onItemTap;
  final VoidCallback? onSeeAll;
  final String? kindLabel;
  final VoidCallback? onKindTap;

  @override
  Widget build(BuildContext context) => KeepAliveWrapper(
    child: BlocProvider<PagedCubit<CardDisplayModel>>(
      key: ValueKey(queryKey),
      create: (_) =>
          PagedCubit<CardDisplayModel>(fetcher, keyOf: cardKey)..load(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeRowHeader(
            title: title,
            kindLabel: kindLabel,
            onKindTap: onKindTap,
            onSeeAll: onSeeAll,
          ),
          const SizedBox(height: Space.sm),
          PagedHorizontalList<CardDisplayModel>(
            height: PosterRowMetrics.height(context),
            loadingBuilder: (_) => const PosterRowSkeleton(),
            itemBuilder: (context, item, _) {
              final heroTag = '$title-${item.contentType.name}-${item.id}';

              return MediaPosterCard(
                item: item,
                heroTag: heroTag,
                onTap: () => onItemTap(item, heroTag),
              );
            },
          ),
        ],
      ),
    ),
  );
}
