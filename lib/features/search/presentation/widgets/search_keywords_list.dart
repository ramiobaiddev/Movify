import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/paging/widgets/sliver_paged_grid.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/search/presentation/widgets/search_empty_state.dart';
import 'package:movify/features/search/presentation/widgets/search_keyword_tile.dart';
import 'package:movify/features/search/presentation/widgets/search_list_skeleton.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';
import 'package:movify/shared/domain/entites/keyword.dart';

/// Paginated list of keyword results. Tapping opens SeeAll filtered by this keyword.
class SearchKeywordsList extends StatelessWidget {
  const SearchKeywordsList({super.key, required this.kind});

  /// Opens See all in this kind.
  final ContentType kind;

  void _onKeywordTap(BuildContext context, Keyword keyword) {
    FocusManager.instance.primaryFocus?.unfocus();
    context.pushNamed(
      RouteName.seeAll,
      extra: SeeAllArgs.discover(
        kind: kind,
        filters: DiscoverFilters(keywords: {keyword}),
        title: keyword.name,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => SliverPagedGrid<Keyword>(
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 1,
      mainAxisExtent: 52,
      mainAxisSpacing: Space.xsm,
    ),
    loadingBuilder: (context) => const SearchListSkeleton(),
    emptyBuilder: (context) {
      final l10n = AppLocalizations.of(context)!;

      return SearchEmptyState(
        title: l10n.noKeywordsFound,
        message: l10n.noKeywordsMessage,
      );
    },
    itemBuilder: (context, keyword, index) => SearchKeywordTile(
      keyword: keyword,
      onTap: () => _onKeywordTap(context, keyword),
    ),
  );
}
