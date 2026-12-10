import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Which suggestion list a title offers.
enum RelatedList {
  recommended,
  similar;

  String title(AppLocalizations l10n) => switch (this) {
    RelatedList.recommended => l10n.recommended,
    RelatedList.similar => l10n.similar,
  };
}

/// Everything the Recommended / Similar screen needs to load its list.
class RelatedArgs {
  const RelatedArgs({required this.kind, required this.id, required this.list});

  final ContentType kind;
  final int id;
  final RelatedList list;
}
