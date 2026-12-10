import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/discover/presentation/models/discover_collection.dart';
import 'package:movify/features/discover/presentation/widgets/collection_card.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

/// Two-column grid of picture cards, one per hand-picked collection.
class CollectionsSection extends StatelessWidget {
  const CollectionsSection({
    super.key,
    required this.kind,
    required this.collections,
    required this.onTap,
  });

  final ContentType kind;
  final List<DiscoverCollection> collections;
  final ValueChanged<DiscoverCollection> onTap;

  @override
  Widget build(BuildContext context) {
    final columns = MediaQuery.widthOf(context) >= SizeConfig.tablet ? 4 : 2;
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(l10n.collections),
        const SizedBox(height: Space.xsm),
        Text(
          l10n.exploreCollections,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: colors.textContrast),
        ),
        const SizedBox(height: Space.lg),
        GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: Space.lg,
          crossAxisSpacing: Space.md,
          childAspectRatio: 16 / 9,
          children: [
            for (final collection in collections)
              CollectionCard(
                name: collection.localizedName(l10n),
                picture: collection.pictureFor(kind),
                onTap: () => onTap(collection),
              ),
          ],
        ),
      ],
    );
  }
}
