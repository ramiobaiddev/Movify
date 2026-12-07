import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/paging/paged_cubit.dart';
import 'package:movify/features/see_all/presentation/cubit/see_all_cubit.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/features/see_all/presentation/models/see_all_title.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/see_all_controls_sliver.dart';
import 'package:movify/features/see_all/presentation/widgets/grid/see_all_poster_grid.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_header_sliver.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

/// Body of SeeAllView using pure widget composition matching Figma See All flow.
class SeeAllViewBody extends StatelessWidget {
  const SeeAllViewBody({super.key, required this.args});

  final SeeAllArgs args;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<SeeAllCubit>();
    final state = cubit.state;
    final keepHero = hasActiveSeeAllHero(args, state.filters.keywords);
    final title = resolveSeeAllTitle(
      context,
      args: args,
      state: state,
      keepHero: keepHero,
    );

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SeeAllHeaderSliver(
          title: args.title != null && keepHero ? args.title! : title,
          hero: keepHero ? args.hero : null,
          showReset: !args.isFixed && state.filters.hasFilters,
          onReset: cubit.reset,
        ),
        if (!args.isFixed)
          SeeAllControlsSliver(
            kind: state.kind,
            filters: state.filters,
            onKindChanged: cubit.setKind,
            onFiltersChanged: cubit.applyFilters,
          ),
        const SliverToBoxAdapter(child: SizedBox(height: Space.md)),
        BlocProvider<PagedCubit<CardDisplayModel>>.value(
          key: ValueKey(state.revision),
          value: state.list,
          child: const SeeAllPosterGrid(),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: Space.x2xl)),
      ],
    );
  }
}
