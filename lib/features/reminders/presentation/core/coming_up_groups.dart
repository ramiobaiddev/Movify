import 'package:movify/features/reminders/domain/entities/reminder.dart';

enum DateBucket { today, tomorrow, thisWeek, later }

/// One row of Coming up: a single release, or every upcoming episode of one
/// series folded together.
sealed class ComingUpEntry {
  const ComingUpEntry();

  /// The day it first comes out; decides which section it sits in.
  DateTime get date;
}

final class SingleEntry extends ComingUpEntry {
  const SingleEntry(this.reminder);

  final Reminder reminder;

  @override
  DateTime get date => reminder.releaseDate;
}

final class SeriesEntry extends ComingUpEntry {
  const SeriesEntry(this.episodes);

  /// Soonest first, at least two.
  final List<Reminder> episodes;

  @override
  DateTime get date => episodes.first.releaseDate;
}

class ComingUpSection {
  const ComingUpSection(this.bucket, this.entries);

  final DateBucket bucket;

  /// Soonest first, never empty.
  final List<ComingUpEntry> entries;
}

/// Splits upcoming reminders into Today, Tomorrow, This week and Later, and
/// folds the episodes of one series into a single entry placed by its next
/// episode. Empty sections are left out.
List<ComingUpSection> groupComingUp(List<Reminder> coming, DateTime now) {
  final episodes = <int, List<Reminder>>{};
  for (final reminder in coming.where((r) => r.isEpisode)) {
    episodes.putIfAbsent(reminder.id, () => []).add(reminder);
  }
  for (final list in episodes.values) {
    list.sort(_byRelease);
  }

  final entries = <ComingUpEntry>[];
  for (final reminder in coming) {
    final series = episodes[reminder.id];
    if (series == null || series.length == 1) {
      entries.add(SingleEntry(reminder));
    } else if (series.first.key == reminder.key) {
      entries.add(SeriesEntry(series));
    }
  }
  entries.sort((a, b) => a.date.compareTo(b.date));

  final today = DateTime.utc(now.year, now.month, now.day);
  final byBucket = {for (final b in DateBucket.values) b: <ComingUpEntry>[]};
  for (final entry in entries) {
    final date = DateTime.utc(entry.date.year, entry.date.month, entry.date.day);
    byBucket[_bucketFor(date.difference(today).inDays)]!.add(entry);
  }

  return [
    for (final b in DateBucket.values)
      if (byBucket[b]!.isNotEmpty) ComingUpSection(b, byBucket[b]!),
  ];
}

DateBucket _bucketFor(int days) => switch (days) {
  <= 0 => DateBucket.today,
  1 => DateBucket.tomorrow,
  <= 7 => DateBucket.thisWeek,
  _ => DateBucket.later,
};

int _byRelease(Reminder a, Reminder b) {
  final byDate = a.releaseDate.compareTo(b.releaseDate);

  return byDate != 0
      ? byDate
      : (a.episodeNumber ?? 0).compareTo(b.episodeNumber ?? 0);
}
