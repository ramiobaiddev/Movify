import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';

/// Compact banner shown to guests who have saved favorites: signing in backs
/// them up across devices.
class FavoriteSignInCard extends StatelessWidget {
  const FavoriteSignInCard({super.key, required this.onDismiss});

  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceCommentCard,
        borderRadius: BorderRadius.circular(Radii.md),
        border: Border.all(color: colors.surfaceDivider.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.md,
        ),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.primaryDefault.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(Radii.sm),
              ),
              child: Padding(
                padding: const EdgeInsets.all(Space.sm),
                child: Icon(
                  Icons.cloud_upload_outlined,
                  color: colors.primary300,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Keep your favorites safe', style: textTheme.titleSmall),
                  const SizedBox(height: Space.xsm),
                  Text(
                    'Sign in to sync across devices',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.textContrast,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: Space.sm),
            FilledButton(
              onPressed: () => context.pushNamed(RouteName.login),
              style: FilledButton.styleFrom(
                backgroundColor: colors.buttonPrimary,
                foregroundColor: colors.textOnImage,
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.md,
                  vertical: Space.sm,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Radii.full),
                ),
              ),
              child: Text(
                'Sign in',
                style: textTheme.labelMedium?.copyWith(
                  color: colors.textOnImage,
                ),
              ),
            ),
            const SizedBox(width: Space.xsm),
            GestureDetector(
              onTap: onDismiss,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.all(Space.xsm),
                child: Icon(
                  Icons.close_rounded,
                  color: colors.iconSecondary,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
