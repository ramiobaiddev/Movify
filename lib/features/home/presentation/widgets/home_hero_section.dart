import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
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
            final Widget child;
            if (state.isFirstLoading || state.status == PagedStatus.initial) {
              child = const HomeHeroSkeleton(key: ValueKey('loading'));
            } else if (state.isFirstError) {
              child = HomeHeroErrorView(
                key: const ValueKey('error'),
                onRetry: () =>
                    context.read<PagedCubit<CardDisplayModel>>().refresh(),
              );
            } else if (state.items.isEmpty) {
              child = const SizedBox.shrink(key: ValueKey('empty'));
            } else {
              child = StackedCardsCarousel(
                key: const ValueKey('content'),
                cardModel: state.items,
              );
            }

            return AnimatedSwitcher(
              duration: Motion.resolve(context, Motion.medium),
              switchInCurve: Motion.enter,
              switchOutCurve: Motion.exit,
              layoutBuilder: (currentChild, previousChildren) => Stack(
                alignment: Alignment.topCenter,
                children: [...previousChildren, ?currentChild],
              ),
              child: child,
            );
          },
        ),
  );
}
