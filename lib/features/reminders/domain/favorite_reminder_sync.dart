import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';

/// Keeps one automatic reminder per announced episode of every favorite
/// series. Reminders the user set by hand are never touched.
///
/// It runs when the app opens, at most once a day unless the favorites
/// changed, so a series that gets new dates is picked up on the next launch.
class FavoriteReminderSync {
  FavoriteReminderSync(
    this._repo,
    this._source, {
    DateTime Function()? now,
    this.minInterval = const Duration(hours: 20),
    this.horizon = const Duration(days: 30),
    this.maxPerSeries = 10,
  }) : _now = now ?? DateTime.now;

  final ReminderRepo _repo;
  final UpcomingEpisodeSource _source;
  final DateTime Function() _now;
  final Duration minInterval;

  /// How far ahead automatic episode reminders are created.
  final Duration horizon;

  /// Maximum upcoming automatic episodes kept per series at one time.
  final int maxPerSeries;

  /// True when reminders were added, changed or removed.
  Future<bool> sync(List<FavoriteSeries> favorites, {bool force = false}) async {
    final prefs = await _repo.getPrefs();
    final existing = await _repo.getAll();
    final autos = existing.where((r) => r.auto).toList();

    if (!prefs.favoritesEnabled) {
      for (final reminder in autos) {
        await _repo.remove(reminder.key);
      }

      return autos.isNotEmpty;
    }

    final now = _now();
    final ids = favorites.map((f) => f.id).toSet();
    final last = await _repo.getSyncState();
    final due =
        force ||
        last == null ||
        now.difference(last.at) >= minInterval ||
        !_sameIds(last.seriesIds, ids);
    if (!due) {
      return false;
    }

    var changed = false;

    // Unfavorited series lose their automatic reminders and dismissed history,
    // so re-favoriting the series later starts fresh.
    for (final reminder in autos.where((r) => !ids.contains(r.id))) {
      await _repo.remove(reminder.key);
      changed = true;
    }

    final dismissed = await _repo.getDismissed();
    if (last != null) {
      for (final seriesId in last.seriesIds.difference(ids)) {
        final prefix = '${ContentType.series.name}-$seriesId-';
        for (final key
            in dismissed.where((k) => k.startsWith(prefix)).toList()) {
          await _repo.undismiss(key);
        }
      }
    }
    final manual = existing.where((r) => !r.auto).map((r) => r.key).toSet();
    final saved = {for (final r in autos) r.key: r};

    final cutoff = DateTime(now.year, now.month, now.day).add(horizon);

    for (final series in favorites) {
      final episodes = await _source.upcoming(series.id, now);
      if (episodes == null) {
        continue;
      }

      final upcoming =
          episodes.where((e) => !e.airDate.isAfter(cutoff)).toList()
            ..sort((a, b) {
              final byDate = a.airDate.compareTo(b.airDate);

              return byDate != 0
                  ? byDate
                  : a.episodeNumber.compareTo(b.episodeNumber);
            });

      final wanted = <String, Reminder>{};
      for (final episode in upcoming.take(maxPerSeries)) {
        final reminder = Reminder(
          id: series.id,
          contentType: ContentType.series,
          title: series.title,
          posterPath: series.posterPath,
          backdropPath: series.backdropPath,
          releaseDate: episode.airDate,
          seasonNumber: episode.seasonNumber,
          episodeNumber: episode.episodeNumber,
          auto: true,
        );
        if (!dismissed.contains(reminder.key) &&
            !manual.contains(reminder.key)) {
          wanted[reminder.key] = reminder;
        }
      }

      // An episode that lost its date, or moved out of the list. Ones that
      // already aired stay until the user clears them.
      final stale = autos.where(
        (r) => r.id == series.id && !r.isOut(now) && !wanted.containsKey(r.key),
      );
      for (final reminder in stale) {
        await _repo.remove(reminder.key);
        changed = true;
      }

      for (final reminder in wanted.values) {
        if (saved[reminder.key] != reminder) {
          await _repo.save(reminder);
          changed = true;
        }
      }
    }

    await _repo.saveSyncState(FavoriteSyncState(at: now, seriesIds: ids));

    return changed;
  }

  bool _sameIds(Set<int> a, Set<int> b) =>
      a.length == b.length && a.containsAll(b);
}
