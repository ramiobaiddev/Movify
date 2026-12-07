import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/search/domain/entities/search_history_entity.dart';
import 'package:movify/features/search/presentation/widgets/search_history_header.dart';
import 'package:movify/features/search/presentation/widgets/search_history_tile.dart';

/// Scrollable list of recent search items with a header and dividers.
class SearchHistoryList extends StatelessWidget {
  const SearchHistoryList({
    super.key,
    required this.history,
    required this.onItemTap,
    required this.onItemDelete,
    required this.onClearAll,
  });

  final List<SearchHistoryEntity> history;
  final ValueChanged<SearchHistoryEntity> onItemTap;
  final ValueChanged<SearchHistoryEntity> onItemDelete;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: Space.lg)),
          SliverToBoxAdapter(
            child: SearchHistoryHeader(onClearAll: onClearAll),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: Space.lg)),
          SliverList.separated(
            itemCount: history.length,
            separatorBuilder: (_, _) => Divider(
              height: 1,
              indent: Space.lg,
              endIndent: Space.lg,
              color: colors.surfaceDivider.withValues(alpha: 0.1),
            ),
            itemBuilder: (context, index) {
              final item = history[index];
              return SearchHistoryTile(
                item: item,
                onTap: () => onItemTap(item),
                onDelete: () => onItemDelete(item),
              );
            },
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: MediaQuery.paddingOf(context).bottom + Space.lg,
            ),
          ),
        ],
      ),
    );
  }
}
