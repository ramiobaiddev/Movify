import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/favorite/presentation/widgets/favorite_poster_fan.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Shown to guests who have saved something: says how many favorites exist
/// only on this phone and offers to back them up by signing in. The whole
/// card opens sign in; the cross hides it for a while.
class FavoriteSignInCard extends StatelessWidget {
  const FavoriteSignInCard({
    super.key,
    required this.count,
    required this.posterPaths,
    required this.onDismiss,
  });

  final int count;

  /// Up to three poster paths, newest first.
  final List<String> posterPaths;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final title = count == 1
        ? '1 favorite is only on this phone'
        : '$count favorites are only on this phone';

    return PressScale(
      onTap: () => context.pushNamed(RouteName.login),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceBottomSheet,
          borderRadius: BorderRadius.circular(Radii.sm),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.md,
              ),
              child: Row(
                spacing: Space.md,
                children: [
                  FavoritePosterFan(posterPaths: posterPaths),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: Space.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: Space.xsm,
                        children: [
                          Text(
                            title,
                            style: text.titleSmall?.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            AppLocalizations.of(context)!.signInToBackThemUp,
                            style: text.bodySmall?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Semantics(
                button: true,
                label: AppLocalizations.of(context)!.dismiss,
                child: GestureDetector(
                  onTap: onDismiss,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(Space.md),
                    child: Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: colors.iconSecondary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
