import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/paging/paged_cubit.dart';
import 'package:movify/features/see_all/presentation/cubit/see_all_cubit.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/features/see_all/presentation/models/see_all_title.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/see_all_controls_sliver.dart';
import 'package:movify/features/see_all/presentation/widgets/grid/see_all_back_to_top_button.dart';
import 'package:movify/features/see_all/presentation/widgets/grid/see_all_poster_grid.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_header_sliver.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

/// Body of SeeAllView using pure widget composition matching Figma See All flow.
class SeeAllViewBody extends StatefulWidget {
  const SeeAllViewBody({super.key, required this.args});

  final SeeAllArgs args;

  @override
  State<SeeAllViewBody> createState() => _SeeAllViewBodyState();
}

class _SeeAllViewBodyState extends State<SeeAllViewBody> {
  static const double _backToTopThreshold = 450;

  late final ScrollController _scrollController;
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    final shouldShow =
        _scrollController.hasClients &&
        _scrollController.offset > _backToTopThreshold;
    if (shouldShow != _showBackToTop) {
      setState(() => _showBackToTop = shouldShow);
    }
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) {
      return;
    }
    if (Motion.reduced(context)) {
      _scrollController.jumpTo(0);
      return;
    }
    _scrollController.animateTo(0, duration: Motion.long, curve: Motion.enter);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<SeeAllCubit>();
    final state = cubit.state;
    final keepHero = hasActiveSeeAllHero(widget.args, state.filters.keywords);
    final title = resolveSeeAllTitle(
      context,
      args: widget.args,
      state: state,
      keepHero: keepHero,
    );

    return Stack(
      children: [
        CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SeeAllHeaderSliver(
              title: widget.args.title != null && keepHero
                  ? widget.args.title!
                  : title,
              hero: keepHero ? widget.args.hero : null,
              showReset: !widget.args.isFixed && state.filters.hasFilters,
              onReset: cubit.reset,
            ),
            if (!widget.args.isFixed)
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
        ),
        PositionedDirectional(
          end: Space.lg,
          bottom: Space.lg,
          child: SeeAllBackToTopButton(
            visible: _showBackToTop,
            onTap: _scrollToTop,
          ),
        ),
      ],
    );
  }
}
