import 'package:material_ui/material_ui.dart';
import 'package:movify/l10n/app_localizations.dart';

enum SearchTab {
  moviesAndSeries,
  movies,
  series,
  people,
  keywords;

  String localizedLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (this) {
      SearchTab.moviesAndSeries => l10n.moviesAndSeries,
      SearchTab.movies => l10n.movies,
      SearchTab.series => l10n.series,
      SearchTab.people => l10n.people,
      SearchTab.keywords => l10n.keywords,
    };
  }
}
