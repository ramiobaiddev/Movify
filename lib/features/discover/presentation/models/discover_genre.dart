import 'package:material_ui/material_ui.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/l10n/app_localizations.dart';

/// One of the genre chips on Discover. TMDB numbers movie and tv genres
/// differently, so each chip carries both ids.
class DiscoverGenre {
  const DiscoverGenre(this.name, this.movieId, this.tvId);

  final String name;
  final int movieId;
  final int tvId;

  int idFor(ContentType kind) => kind == ContentType.movies ? movieId : tvId;

  String localizedName(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (movieId) {
      28 => l10n.genreAction,
      12 => l10n.genreAdventure,
      16 => l10n.genreAnimation,
      53 => l10n.genreThriller,
      10751 => l10n.genreFamily,
      _ => name,
    };
  }

  static const all = <DiscoverGenre>[
    DiscoverGenre('Action', 28, 10759),
    DiscoverGenre('Adventure', 12, 10759),
    DiscoverGenre('Animation', 16, 16),
    DiscoverGenre('Thriller', 53, 80),
    DiscoverGenre('Family', 10751, 10751),
  ];
}

/// A genre in the full directory.
class GenreOption {
  const GenreOption(this.name, this.id);

  final String name;
  final int id;

  String localizedName(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (id) {
      28 => l10n.genreAction,
      10759 => l10n.genreActionAdventure,
      12 => l10n.genreAdventure,
      16 => l10n.genreAnimation,
      35 => l10n.genreComedy,
      80 => l10n.genreCrime,
      99 => l10n.genreDocumentary,
      18 => l10n.genreDrama,
      10751 => l10n.genreFamily,
      14 => l10n.genreFantasy,
      36 => l10n.genreHistory,
      27 => l10n.genreHorror,
      10762 => l10n.genreKids,
      10402 => l10n.genreMusic,
      9648 => l10n.genreMystery,
      10749 => l10n.genreRomance,
      878 => l10n.genreSciFi,
      10765 => l10n.genreSciFiFantasy,
      53 => l10n.genreThriller,
      10752 => l10n.genreWar,
      10768 => l10n.genreWarPolitics,
      37 => l10n.genreWestern,
      _ => name,
    };
  }

  IconData get icon => switch (id) {
    28 || 10759 => Icons.local_fire_department_rounded,
    12 => Icons.explore_rounded,
    16 => Icons.animation_rounded,
    35 => Icons.sentiment_very_satisfied_rounded,
    80 => Icons.local_police_rounded,
    99 => Icons.videocam_rounded,
    18 => Icons.theater_comedy_rounded,
    10751 => Icons.family_restroom_rounded,
    14 => Icons.auto_awesome_rounded,
    36 => Icons.account_balance_rounded,
    27 => Icons.nights_stay_rounded,
    10402 => Icons.music_note_rounded,
    9648 => Icons.search_rounded,
    10749 => Icons.favorite_rounded,
    878 || 10765 => Icons.rocket_launch_rounded,
    53 => Icons.bolt_rounded,
    10752 || 10768 => Icons.shield_rounded,
    37 => Icons.wb_sunny_rounded,
    10762 => Icons.child_care_rounded,
    _ => Icons.movie_filter_rounded,
  };

  /// Every genre worth browsing, per kind (ids differ between movie and tv).
  static List<GenreOption> forKind(ContentType kind) =>
      kind == ContentType.movies ? _movies : _tv;

  static const _movies = <GenreOption>[
    GenreOption('Action', 28),
    GenreOption('Adventure', 12),
    GenreOption('Animation', 16),
    GenreOption('Comedy', 35),
    GenreOption('Crime', 80),
    GenreOption('Documentary', 99),
    GenreOption('Drama', 18),
    GenreOption('Family', 10751),
    GenreOption('Fantasy', 14),
    GenreOption('History', 36),
    GenreOption('Horror', 27),
    GenreOption('Music', 10402),
    GenreOption('Mystery', 9648),
    GenreOption('Romance', 10749),
    GenreOption('Science Fiction', 878),
    GenreOption('Thriller', 53),
    GenreOption('War', 10752),
    GenreOption('Western', 37),
  ];

  static const _tv = <GenreOption>[
    GenreOption('Action & Adventure', 10759),
    GenreOption('Animation', 16),
    GenreOption('Comedy', 35),
    GenreOption('Crime', 80),
    GenreOption('Documentary', 99),
    GenreOption('Drama', 18),
    GenreOption('Family', 10751),
    GenreOption('Kids', 10762),
    GenreOption('Mystery', 9648),
    GenreOption('Sci-Fi & Fantasy', 10765),
    GenreOption('War & Politics', 10768),
    GenreOption('Western', 37),
  ];
}
