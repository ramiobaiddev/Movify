import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/features/details/presentation/core/details_links.dart';
import 'package:movify/features/details/presentation/feeds/related_fetchers.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/models/related_args.dart';
import 'package:movify/features/details/presentation/widgets/details/related_row.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Recommended and Similar rows.
class RelatedSections extends StatelessWidget {
  const RelatedSections({super.key, required this.content});

  final DetailsContent content;

  @override
  Widget build(BuildContext context) {
    final fetchers = getIt<RelatedFetchers>();
    final kind = content.kind;
    final id = content.id;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        RelatedRow(
          title: l10n.recommended,
          queryKey: 'recommended-$kind-$id',
          fetcher: fetchers.recommended(kind, id),
          bottomSpacing: Space.x3xl,
          onTitleTap: () =>
              context.openRelated(content, RelatedList.recommended),
        ),
        RelatedRow(
          title: l10n.similar,
          queryKey: 'similar-$kind-$id',
          fetcher: fetchers.similar(kind, id),
          onTitleTap: () => context.openRelated(content, RelatedList.similar),
        ),
      ],
    );
  }
}
