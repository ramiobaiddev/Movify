import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/details/review_card.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

/// Top two reviews and a link to the rest.
class ReviewsSection extends StatelessWidget {
  const ReviewsSection({super.key, required this.reviews, this.onSeeMore});

  static const int _previewCount = 2;

  final List<ReviewItem> reviews;

  /// Opens the full list. The link is hidden when null or when there is
  /// nothing more to show.
  final VoidCallback? onSeeMore;

  @override
  Widget build(BuildContext context) {
    if (reviews.isEmpty) {
      return const SizedBox.shrink();
    }
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final showHeaderLink = onSeeMore != null && reviews.length > 1;
    final showFooterLink = onSeeMore != null && reviews.length > _previewCount;
    final preview = reviews.take(_previewCount).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            l10n.reviews,
            onTap: showHeaderLink ? onSeeMore : null,
            semanticLabel: showHeaderLink
                ? '${l10n.reviews} · ${l10n.seeAll}'
                : null,
          ),
          const SizedBox(height: Space.md),
          for (var i = 0; i < preview.length; i++) ...[
            if (i > 0) const SizedBox(height: Space.md),
            ReviewCard(review: preview[i]),
          ],
          if (showFooterLink) ...[
            const SizedBox(height: Space.md),
            Semantics(
              button: true,
              label: '${l10n.seeAll} (${reviews.length})',
              child: Material(
                color: colors.surfaceContainerTonal,
                borderRadius: BorderRadius.circular(Radii.md),
                child: InkWell(
                  onTap: onSeeMore,
                  borderRadius: BorderRadius.circular(Radii.md),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 44),
                    child: Center(
                      child: Text(
                        '${l10n.seeAll} (${reviews.length})',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: colors.primaryDefault,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
