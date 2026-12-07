import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/domain/enums/discover_sort.dart';

/// A feeling to pick a watch by. Each one stands for a few genres.
///
/// The gradients are artwork from the design, not theme colours, so they do
/// not change with the theme.
enum Mood {
  escapeReality(
    label: 'Escape Reality',
    emoji: Assets.rocketIcons,
    icon: Icons.rocket_launch_rounded,
    from: Color(0xFF00B4DB),
    to: Color(0xFF0083B0),
    movieGenres: {14, 878, 12},
    tvGenres: {10765, 10759},
    minRating: 6.5,
  ),
  laughOutLoud(
    label: 'Laugh Out Loud',
    emoji: Assets.smileIcons,
    icon: Icons.sentiment_very_satisfied_rounded,
    to: Color(0xFFF7971E),
    from: Color(0xFFFFD200),
    dark: true,
    movieGenres: {35, 10749, 16},
    tvGenres: {35, 16, 10751},
    minRating: 6.8,
    maxRuntime: 120,
  ),
  solveTheMystery(
    label: 'Solve the Mystery',
    emoji: Assets.detectiveIcons,
    icon: Icons.manage_search_rounded,
    from: Color(0xFF654EA3),
    to: Color(0xFFEAAFC8),
    movieGenres: {9648, 80, 53},
    tvGenres: {9648, 80},
    minRating: 7.0,
  ),
  thoughtProvoking(
    label: 'Thought Provoking',
    emoji: Assets.brainIcons,
    icon: Icons.psychology_rounded,
    from: Color(0xFF0F2027),
    to: Color(0xFF2C5364),
    movieGenres: {18, 99, 36},
    tvGenres: {18, 99},
    minRating: 7.5,
    sort: DiscoverSort.ratingAsc,
  ),
  adrenalineRush(
    label: 'Adrenaline Rush',
    emoji: Assets.fireIcons,
    icon: Icons.local_fire_department_rounded,
    from: Color(0xFFED213A),
    to: Color(0xFF93291E),
    movieGenres: {28, 53, 12},
    tvGenres: {10759, 80},
    minRating: 6.5,
  ),
  familyTime(
    label: 'Family Time',
    emoji: Assets.familyIcons,
    icon: Icons.family_restroom_rounded,
    from: Color(0xFF56AB2F),
    to: Color(0xFFA8E063),
    dark: true,
    movieGenres: {10751, 16, 14},
    tvGenres: {10751, 16, 10762},
    minRating: 6.5,
  );

  const Mood({
    required this.label,
    required this.emoji,
    required this.icon,
    required this.from,
    required this.to,
    required this.movieGenres,
    required this.tvGenres,
    this.dark = false,
    this.minRating,
    this.maxRuntime,
    this.sort = DiscoverSort.popularity,
  });

  final String label;
  final String emoji;
  final IconData icon;
  final Color from;
  final Color to;

  /// True when the gradient is light and the label needs dark ink.
  final bool dark;
  final Set<int> movieGenres;
  final Set<int> tvGenres;
  final double? minRating;
  final int? maxRuntime;
  final DiscoverSort sort;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    Mood.escapeReality => l10n.moodEscapeReality,
    Mood.laughOutLoud => l10n.moodLaughOutLoud,
    Mood.solveTheMystery => l10n.moodSolveTheMystery,
    Mood.thoughtProvoking => l10n.moodThoughtProvoking,
    Mood.adrenalineRush => l10n.moodAdrenalineRush,
    Mood.familyTime => l10n.moodFamilyTime,
  };

  /// TMDB genre ids for [kind] (movie and tv ids differ).
  Set<int> genresFor(ContentType kind) =>
      kind == ContentType.movies ? movieGenres : tvGenres;
}
