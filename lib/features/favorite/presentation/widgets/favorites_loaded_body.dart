import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/api/services/tmdb/tmdb_image_size.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
import 'package:movify/features/favorite/presentation/cubits/sign_in_prompt_cubit.dart';
import 'package:movify/features/favorite/presentation/models/favorite_card_mapper.dart';
import 'package:movify/features/favorite/presentation/models/favorite_sort.dart';
import 'package:movify/features/favorite/presentation/widgets/favorite_actions_sheet.dart';
import 'package:movify/features/favorite/presentation/widgets/favorite_count_sort_row.dart';
import 'package:movify/features/favorite/presentation/widgets/favorite_empty_state.dart';
import 'package:movify/features/favorite/presentation/widgets/favorite_sign_in_card.dart';
import 'package:movify/shared/presentation/models/card_display_mappers.dart';
import 'package:movify/shared/presentation/widgets/layout/poster_grid_layout.dart';

/// Scrollable favorites grid with guest backup prompt, sort header and pull-to-refresh.
class FavoritesLoadedBody extends StatelessWidget {
  const FavoritesLoadedBody({
    super.key,
    required this.kind,
    required this.state,
    required this.sort,
    required this.onSortTap,
  });

  final ContentType kind;
  final FavoriteLoaded state;
  final FavoriteSort sort;
  final VoidCallback onSortTap;

  @override
  Widget build(BuildContext context) {
    final items = sort.apply(state.ofType(kind));
    if (items.isEmpty) {
      return FavoriteEmptyState(kind: kind);
    }

    final layout = PosterGridLayout.of(context);

    return RefreshIndicator(
      onRefresh: context.read<FavoriteCubit>().refreshFromCloud,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          if (state.isGuest)
            SliverToBoxAdapter(
              child: BlocBuilder<SignInPromptCubit, SignInPromptState>(
                builder: (context, prompt) {
                  final cubit = context.read<SignInPromptCubit>();
                  if (!prompt.canShow(cubit.now)) {
                    return const SizedBox.shrink();
                  }

                  return Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.lg,
                      Space.lg,
                      Space.lg,
                      0,
                    ),
                    child: FavoriteSignInCard(
                      count: state.items.length,
                      posterPaths: state.newestPosters(),
                      onDismiss: cubit.dismiss,
                    ),
                  );
                },
              ),
            ),
          SliverToBoxAdapter(
            child: FavoriteCountSortRow(
              kind: kind,
              count: items.length,
              sort: sort,
              onSortTap: onSortTap,
            ),
          ),
          SliverSafeArea(
            top: false,
            sliver: SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                Space.lg,
                0,
                Space.lg,
                Space.lg,
              ),
              sliver: SliverGrid.builder(
                gridDelegate: layout.delegate,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];

                  return PosterCard(
                    key: ValueKey(
                      '${item.contentType.name}_${item.specificId}',
                    ),
                    imageUrl: tmdbImageSize(
                      TmdbImageSize.w500,
                      item.posterImage,
                    ),
                    title: item.title,
                    subtitle: item.toCardDisplay().year,
                    rating: item.rating,
                    onTap: () => openFavoriteDetails(GoRouter.of(context), item),
                    onLongPress: () => FavoriteActionsSheet.show(context, item),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
