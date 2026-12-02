import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';

/// Keeps automatic reminders for upcoming favorited movies and up to
/// [maxPerSeries] announced episodes of each favorite series. Reminders the
/// user set by hand are never touched.
///
/// It runs when the app opens, at most once a day unless the favorites
/// changed, so a series that gets new dates is picked up on the next launch.
class FavoriteReminderSync {
  FavoriteReminderSync(
    this._repo,
    this._source, {
    DateTime Function()? now,
    this.minInterval = const Duration(hours: 20),
    this.maxPerSeries = 10,
  }) : _now = now ?? DateTime.now;

  final ReminderRepo _repo;
  final UpcomingEpisodeSource _source;
  final DateTime Function() _now;
  final Duration minInterval;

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
    final today = DateTime(now.year, now.month, now.day);
    // Movies use negative IDs in sync state so they never collide with series.
    final syncIds = favorites
        .map((f) => f.contentType == ContentType.movies ? -f.id : f.id)
        .toSet();
    final activeTitles = favorites
        .map((f) => '${f.contentType.name}-${f.id}')
        .toSet();
    final last = await _repo.getSyncState();
    final due =
        force ||
        last == null ||
        now.difference(last.at) >= minInterval ||
        !_sameIds(last.seriesIds, syncIds);
    if (!due) {
      return false;
    }

    var changed = false;

    // Unfavorited titles lose their automatic reminders and dismissed history,
    // so re-favoriting later starts fresh.
    for (final reminder
        in autos.where((r) => !activeTitles.contains('${r.contentType.name}-${r.id}'))) {
      await _repo.remove(reminder.key);
      changed = true;
    }

    final dismissed = await _repo.getDismissed();
    if (last != null) {
      for (final rawId in last.seriesIds.difference(syncIds)) {
        if (rawId < 0) {
          final movieKey = '${ContentType.movies.name}-${-rawId}';
          if (dismissed.contains(movieKey)) {
            await _repo.undismiss(movieKey);
          }
        } else {
          final prefix = '${ContentType.series.name}-$rawId-';
          for (final key
              in dismissed.where((k) => k.startsWith(prefix)).toList()) {
            await _repo.undismiss(key);
          }
        }
      }
    }
    final manual = existing.where((r) => !r.auto).map((r) => r.key).toSet();
    final saved = {for (final r in autos) r.key: r};

    for (final item in favorites) {
      final wanted = <String, Reminder>{};

      if (item.contentType == ContentType.movies) {
        final date = item.releaseDate;
        if (date != null) {
          final day = DateTime(date.year, date.month, date.day);
          if (!day.isBefore(today)) {
            final reminder = Reminder(
              id: item.id,
              contentType: ContentType.movies,
              title: item.title,
              posterPath: item.posterPath,
              backdropPath: item.backdropPath,
              releaseDate: day,
              auto: true,
            );
            if (!dismissed.contains(reminder.key) &&
                !manual.contains(reminder.key)) {
              wanted[reminder.key] = reminder;
            }
          }
        }
      } else {
        final episodes = await _source.upcoming(item.id, now);
        if (episodes == null) {
          continue;
        }

        final upcoming = List.of(episodes)
          ..sort((a, b) {
            final byDate = a.airDate.compareTo(b.airDate);

            return byDate != 0
                ? byDate
                : a.episodeNumber.compareTo(b.episodeNumber);
          });

        for (final episode in upcoming.take(maxPerSeries)) {
          final reminder = Reminder(
            id: item.id,
            contentType: ContentType.series,
            title: item.title,
            posterPath: item.posterPath,
            backdropPath: item.backdropPath,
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
      }

      // An episode/movie that lost its date, or moved out of the list. Ones
      // that already aired stay until the user clears them.
      final stale = autos.where(
        (r) =>
            r.id == item.id &&
            r.contentType == item.contentType &&
            !r.isOut(now) &&
            !wanted.containsKey(r.key),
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

    await _repo.saveSyncState(FavoriteSyncState(at: now, seriesIds: syncIds));

    return changed;
  }

  bool _sameIds(Set<int> a, Set<int> b) =>
      a.length == b.length && a.containsAll(b);
}
