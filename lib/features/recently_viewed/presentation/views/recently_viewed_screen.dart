import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_cubit.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_state.dart';
import 'package:movify/features/recently_viewed/presentation/mappers/open_viewed_title.dart';
import 'package:movify/features/recently_viewed/presentation/mappers/viewed_title_mapper.dart';
import 'package:movify/features/recently_viewed/presentation/widgets/recently_viewed_empty.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/cards/media_poster_card.dart';
import 'package:movify/shared/presentation/widgets/layout/poster_grid_layout.dart';

/// Every title in the history, newest first. Needs the app-wide
/// [ViewingHistoryCubit].
class RecentlyViewedScreen extends StatelessWidget {
  const RecentlyViewedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final layout = PosterGridLayout.of(context);

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: SafeArea(
        child: BlocBuilder<ViewingHistoryCubit, ViewingHistoryState>(
          builder: (context, state) => CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SeeAllTopBar(
                  title: AppLocalizations.of(context)!.recentlyViewed,
                  showResetButton: false,
                ),
              ),
              if (state.items.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: RecentlyViewedEmpty(),
                )
              else
                SliverPadding(
                  padding: const EdgeInsetsGeometry.symmetric(
                    horizontal: Space.lg,
                  ),
                  sliver: SliverGrid.builder(
                    gridDelegate: layout.delegate,
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final item = state.items[index];

                      return MediaPosterCard(
                        key: ValueKey(item.key),
                        item: item.toCard(),
                        width: null,
                        onTap: () => context.openViewedTitle(item),
                      );
                    },
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: Space.lg)),
            ],
          ),
        ),
      ),
    );
  }
}
