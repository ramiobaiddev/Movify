import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/collapsed_title.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Collapsible hero header above a collection (Figma "Cartoons · Cinematic
/// hero"). Scales with screen width and pins the back button + title on scroll.
class SeeAllHero extends StatelessWidget {
  const SeeAllHero({
    super.key,
    required this.title,
    required this.hero,
    required this.onBack,
  });

  static const double _fadeHeight = 160;

  final String title;
  final SeeAllHeroData hero;
  final VoidCallback onBack;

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
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      expandedHeight: expandedHeight,
      leadingWidth: 36 + Space.lg + Space.sm,
      leading: Padding(
        padding: const EdgeInsets.only(left: Space.lg),
        child: Center(
          child: HeaderCircleAction(
            icon: Icons.arrow_back_ios_new_rounded,
            label: AppLocalizations.of(context)!.back,
            onTap: onBack,
          ),
        ),
      ),
      title: CollapsedTitle(title: title),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: tmdbImageSize(TmdbImageSize.w780, hero.imagePath),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => const SizedBox.shrink(),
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
                      colors.surfacePrimary,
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
                    style: text.headlineLarge?.copyWith(
                      color: colors.textOnImage,
                    ),
                  ),
                  const SizedBox(height: Space.xsm),
                  Text(
                    hero.description,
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
