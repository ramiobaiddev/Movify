import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/l10n/app_localizations.dart';

class FavoriteEmptyState extends StatelessWidget {
  const FavoriteEmptyState({super.key, required this.kind});

  final ContentType kind;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    final browseLabel = kind == ContentType.movies
        ? local.browseMovies
        : local.browseSeries;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.x2xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(Assets.popcornIcon, width: 92, height: 92),
            const SizedBox(height: Space.lg),
            Text(
              local.favoritesEmptyTitle,
              style: textTheme.titleMedium?.copyWith(color: colors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.sm),
            Text(
              local.favoritesEmptyDescription,
              style: textTheme.bodySmall?.copyWith(color: colors.textContrast),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.x2xl),
            ElevatedButton(
              onPressed: () => context.goNamed(RouteName.home),
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.buttonPrimary,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.x3xl,
                  vertical: Space.md,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Radii.lg),
                ),
              ),
              child: Text(
                browseLabel,
                style: textTheme.labelLarge?.copyWith(
                  color: colors.textOnImage,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
