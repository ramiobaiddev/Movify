import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/paging/paged_cubit.dart';
import 'package:movify/core/paging/paged_state.dart';
import 'package:movify/features/home/presentation/feeds/feed_fetchers.dart';
import 'package:movify/features/home/presentation/widgets/home_hero_error_view.dart';
import 'package:movify/features/home/presentation/widgets/home_hero_skeleton.dart';
import 'package:movify/features/home/presentation/widgets/stacked_cards_carousel/stacked_cards_carousel.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

/// Wraps the 3D Hero Carousel with a [PagedCubit] driven by [FeedFetchers.trending].
class HomeHeroSection extends StatelessWidget {
  const HomeHeroSection({super.key, required this.fetchers});

  final FeedFetchers fetchers;

  @override
  Widget build(
    BuildContext context,
  ) => BlocProvider<PagedCubit<CardDisplayModel>>(
    create: (_) => PagedCubit<CardDisplayModel>(
      fetchers.trending(),
      keyOf: cardKey,
    )..load(),
    child:
        BlocBuilder<PagedCubit<CardDisplayModel>, PagedState<CardDisplayModel>>(
          builder: (context, state) {
            if (state.isFirstLoading) {
              return const HomeHeroSkeleton();
            }

            if (state.isFirstError) {
              return HomeHeroErrorView(
                onRetry: () =>
                    context.read<PagedCubit<CardDisplayModel>>().refresh(),
              );
            }

            if (state.items.isEmpty) {
              return const SizedBox.shrink();
            }

            return StackedCardsCarousel(cardModel: state.items);
          },
        ),
  );
}
