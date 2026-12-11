import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/app_chip.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/search/presentation/models/search_tab.dart';

/// Horizontal tabs bar rendering AppChips for SearchTab options.
class SearchTabsBar extends StatelessWidget {
  const SearchTabsBar({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  final SearchTab selectedTab;
  final ValueChanged<SearchTab> onTabSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,

    physics: const BouncingScrollPhysics(),
    padding: const EdgeInsets.symmetric(horizontal: Space.lg),
    child: Row(
      spacing: Space.sm,
      children: [
        for (final tab in SearchTab.values)
          AppChip(
            label: tab.localizedLabel(context),
            selected: tab == selectedTab,
            pill: true,
            onTap: () => onTabSelected(tab),
          ),
      ],
    ),
  );
}
