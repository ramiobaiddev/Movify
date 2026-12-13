import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/collapsed_slot.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/collapsed_title.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_hero_back_button.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_reset_button.dart';

/// Collapsible hero header above a collection (Figma "Cartoons · Cinematic
/// hero"). Scales with screen width and pins the back button + title on scroll.
class SeeAllHero extends StatelessWidget {
  const SeeAllHero({
    super.key,
    required this.title,
    required this.hero,
    required this.onBack,
    this.showReset = false,
    this.onReset,
  });

  static const double _fadeHeight = 200;

  final String title;
  final SeeAllHeroData hero;
  final VoidCallback onBack;
  final bool showReset;
  final VoidCallback? onReset;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final expandedHeight = (MediaQuery.widthOf(context) * 0.68).clamp(
      400.0,
      500.0,
    );

    return SliverAppBar(
      pinned: true,
      stretch: true,
      automaticallyImplyLeading: false,
      backgroundColor: colors.surfacePrimary,
      surfaceTintColor: colors.surfacePrimary.withValues(alpha: 0),
      elevation: 0,
      scrolledUnderElevation: 0,
      expandedHeight: expandedHeight,
      titleSpacing: 0,
      leadingWidth: 48,
      leading: Center(child: SeeAllHeroBackButton(onBack: onBack)),
      actions: [
        if (showReset && onReset != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: Space.lg),
            child: Center(
              child: CollapsedSlot(child: SeeAllResetButton(onReset: onReset!)),
            ),
          ),
      ],
      title: CollapsedTitle(title: title),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: tmdbImageSize(TmdbImageSize.w780, hero.imagePath),
              fit: BoxFit.cover,
              memCacheWidth:
                  (MediaQuery.widthOf(context) *
                          MediaQuery.devicePixelRatioOf(context))
                      .round(),
              placeholder: (_, _) => DecoratedBox(
                decoration: BoxDecoration(color: colors.surfaceBottomSheet),
              ),
              errorWidget: (_, _, _) => DecoratedBox(
                decoration: BoxDecoration(color: colors.surfaceBottomSheet),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: _fadeHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      colors.surfaceBlurBackground.withValues(alpha: 0),
                      colors.surfaceBlurBackground.withValues(alpha: 1),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: Space.lg,
              right: Space.lg,
              bottom: Space.lg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.headlineMedium?.copyWith(
                      color: colors.textOnImage,
                    ),
                  ),
                  const SizedBox(height: Space.xsm),
                  Text(
                    hero.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyMedium?.copyWith(color: colors.textOnImage),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
