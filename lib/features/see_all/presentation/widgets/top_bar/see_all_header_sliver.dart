import 'package:material_ui/material_ui.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_hero.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';

/// Top sliver of [SeeAllViewBody]: renders [SeeAllHero] for active collections
/// or falls back to [SeeAllTopBar].
class SeeAllHeaderSliver extends StatelessWidget {
  const SeeAllHeaderSliver({
    super.key,
    required this.title,
    required this.hero,
    required this.showReset,
    required this.onReset,
  });

  final String title;
  final SeeAllHeroData? hero;
  final bool showReset;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final activeHero = hero;
    if (activeHero != null) {
      return SeeAllHero(
        title: title,
        hero: activeHero,
        onBack: () => Navigator.of(context).maybePop(),
      );
    }

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        child: SeeAllTopBar(
          title: title,
          showResetButton: showReset,
          onBackTap: () => Navigator.of(context).maybePop(),
          onResetTap: onReset,
        ),
      ),
    );
  }
}
