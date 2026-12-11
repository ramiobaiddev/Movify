import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/paging/paged_cubit.dart';
import 'package:movify/core/paging/paged_state.dart';
import 'package:movify/features/search/presentation/cubits/search_cubit/search_cubit.dart';
import 'package:movify/features/search/presentation/cubits/search_cubit/search_state.dart';
import 'package:movify/features/search/presentation/models/search_tab.dart';
import 'package:movify/features/search/presentation/widgets/search_keywords_list.dart';
import 'package:movify/features/search/presentation/widgets/search_people_list.dart';
import 'package:movify/features/search/presentation/widgets/search_poster_grid.dart';
import 'package:movify/features/search/presentation/widgets/search_tabs_bar.dart';

/// Active results view displaying the tabs bar and the corresponding paginated results.
class SearchResultsView extends StatelessWidget {
  const SearchResultsView({super.key, required this.state});

  final SearchActive state;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .start,
    children: [
      const SizedBox(height: Space.lg),
      SearchTabsBar(
        selectedTab: state.tab,
        onTabSelected: (tab) => context.read<SearchCubit>().onTabChanged(tab),
      ),
      const SizedBox(height: Space.x2xl),
      Expanded(
        child: AnimatedSwitcher(
          duration: Motion.long,
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          child: switch (state.tab) {
            SearchTab.moviesAndSeries => _SearchTabResults(
              key: ValueKey('tab_${state.tab.name}'),
              tabKey: '${state.tab.name}_${state.revision}',
              list: state.mediaList,
              sliver: const SearchPosterGrid(isMulti: true),
            ),
            SearchTab.movies || SearchTab.series => _SearchTabResults(
              key: ValueKey('tab_${state.tab.name}'),
              tabKey: '${state.tab.name}_${state.revision}',
              list: state.mediaList,
              sliver: const SearchPosterGrid(),
            ),
            SearchTab.people => _SearchTabResults(
              key: ValueKey('tab_${state.tab.name}'),
              tabKey: '${state.tab.name}_${state.revision}',
              list: state.peopleList,
              sliver: const SearchPeopleList(),
            ),
            SearchTab.keywords => _SearchTabResults(
              key: ValueKey('tab_${state.tab.name}'),
              tabKey: '${state.tab.name}_${state.revision}',
              list: state.keywordList,
              sliver: SearchKeywordsList(kind: state.mediaKind),
            ),
          },
        ),
      ),
    ],
  );
}

class _SearchTabResults<T> extends StatelessWidget {
  const _SearchTabResults({
    super.key,
    required this.tabKey,
    required this.list,
    required this.sliver,
  });

  final String tabKey;
  final PagedCubit<T>? list;
  final Widget sliver;

  @override
  Widget build(BuildContext context) {
    final cubit = list;
    if (cubit == null) {
      return const SizedBox.shrink();
    }

    return BlocProvider<PagedCubit<T>>.value(
      key: ValueKey(tabKey),
      value: cubit,
      child: Column(
        children: [
          _RevalidatingBar<T>(cubit: cubit),
          Expanded(
            child: CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.paddingOf(context).bottom + Space.x2xl,
                  ),
                  sliver: sliver,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RevalidatingBar<T> extends StatelessWidget {
  const _RevalidatingBar({required this.cubit});

  final PagedCubit<T> cubit;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<PagedCubit<T>, PagedState<T>>(
        bloc: cubit,
        builder: (context, state) {
          final refreshing =
              state.status == PagedStatus.loading && state.items.isNotEmpty;
          if (!refreshing) {
            return const SizedBox(height: 2);
          }
          return LinearProgressIndicator(
            minHeight: 2,
            color: context.colors.primaryDefault,
            backgroundColor: Colors.transparent,
          );
        },
      );
}
