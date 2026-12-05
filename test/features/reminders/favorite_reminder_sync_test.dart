import 'package:flutter_test/flutter_test.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';
import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';
import 'package:movify/features/reminders/domain/entities/upcoming_episode.dart';
import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';

class _MemoryRepo implements ReminderRepo {
  final items = <String, Reminder>{};
  final dismissed = <String>{};
  NotificationPrefs prefs = const NotificationPrefs();
  FavoriteSyncState? syncState;

  @override
  Future<List<Reminder>> getAll() async => items.values.toList();

  @override
  Future<void> save(Reminder reminder) async => items[reminder.key] = reminder;

  @override
  Future<void> remove(String key) async => items.remove(key);

  @override
  Future<NotificationPrefs> getPrefs() async => prefs;

  @override
  Future<void> savePrefs(NotificationPrefs prefs) async => this.prefs = prefs;

  @override
  Future<Set<String>> getDismissed() async => {...dismissed};

  @override
  Future<void> dismiss(String key) async => dismissed.add(key);

  @override
  Future<void> undismiss(String key) async => dismissed.remove(key);

  @override
  Future<FavoriteSyncState?> getSyncState() async => syncState;

  @override
  Future<void> saveSyncState(FavoriteSyncState state) async =>
      syncState = state;
  DateTime? releasesSeen;

  @override
  Future<DateTime?> getReleasesLastSeen() async => releasesSeen;

  @override
  Future<void> markReleasesSeen(DateTime at) async => releasesSeen = at;
}

class _FakeSource implements UpcomingEpisodeSource {
  final bySeries = <int, List<UpcomingEpisode>?>{};
  int calls = 0;

  @override
  Future<List<UpcomingEpisode>?> upcoming(int seriesId, DateTime today) async {
    calls++;

    return bySeries[seriesId];
  }
}

class _Noop implements ReminderNotifier, AnnouncementTopic {
  @override
  Future<void> schedule(List<ReminderSlot> slots) async {}

  @override
  Future<void> cancelAll() async {}

  @override
  Future<void> setSubscribed({required bool subscribed}) async {}
}

UpcomingEpisode _ep(int number, DateTime date) =>
    UpcomingEpisode(seasonNumber: 38, episodeNumber: number, airDate: date);

const _simpsons = FavoriteSeries(id: 456, title: 'The Simpsons', posterPath: '/s.jpg');
const _other = FavoriteSeries(id: 7, title: 'Other', posterPath: '/o.jpg');

void main() {
  var now = DateTime(2026, 11, 29, 12);
  late _MemoryRepo repo;
  late _FakeSource source;
  late FavoriteReminderSync sync;

  setUp(() {
    now = DateTime(2026, 11, 29, 12);
    repo = _MemoryRepo();
    source = _FakeSource();
    sync = FavoriteReminderSync(repo, source, now: () => now);
  });

  test('creates a reminder for every announced episode', () async {
    source.bySeries[456] = [
      _ep(10, DateTime(2026, 12, 6)),
      _ep(11, DateTime(2026, 12, 13)),
      _ep(12, DateTime(2026, 12, 20)),
    ];

    final changed = await sync.sync([_simpsons]);

    expect(changed, isTrue);
    expect(repo.items, hasLength(3));
    expect(repo.items.values.every((r) => r.auto), isTrue);
    expect(repo.items['series-456-s38-e11']!.releaseDate, DateTime(2026, 12, 13));
  });

  test('a series with no announced episodes gets nothing, then picks them up', () async {
    source.bySeries[456] = const [];
    await sync.sync([_simpsons]);
    expect(repo.items, isEmpty);

    // A day later TMDB has announced one.
    now = DateTime(2026, 11, 30, 12);
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
    final changed = await sync.sync([_simpsons]);

    expect(changed, isTrue);
    expect(repo.items.keys, ['series-456-s38-e10']);
  });

  test('a moved date updates the reminder, a removed date removes it', () async {
    source.bySeries[456] = [
      _ep(10, DateTime(2026, 12, 6)),
      _ep(11, DateTime(2026, 12, 13)),
    ];
    await sync.sync([_simpsons]);

    now = DateTime(2026, 11, 30, 12);
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 8))];
    await sync.sync([_simpsons]);

    expect(repo.items.keys, ['series-456-s38-e10']);
    expect(repo.items.values.single.releaseDate, DateTime(2026, 12, 8));
  });

  test('unfavoriting removes the automatic reminders but not manual ones', () async {
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
    await sync.sync([_simpsons]);
    final manual = Reminder(
      id: 456,
      contentType: ContentType.series,
      title: 'The Simpsons',
      posterPath: '/s.jpg',
      releaseDate: DateTime(2026, 12, 6),
      seasonNumber: 38,
      episodeNumber: 99,
    );
    await repo.save(manual);

    await sync.sync(const []);

    expect(repo.items.keys, [manual.key]);
  });

  test('a manual reminder for the same episode is left as it is', () async {
    final manual = Reminder(
      id: 456,
      contentType: ContentType.series,
      title: 'The Simpsons',
      posterPath: '/s.jpg',
      releaseDate: DateTime(2026, 12, 6),
      seasonNumber: 38,
      episodeNumber: 10,
    );
    await repo.save(manual);
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];

    await sync.sync([_simpsons]);

    expect(repo.items.values.single.auto, isFalse);
  });

  test('a dismissed episode is not added again', () async {
    repo.dismissed.add('series-456-s38-e10');
    source.bySeries[456] = [
      _ep(10, DateTime(2026, 12, 6)),
      _ep(11, DateTime(2026, 12, 13)),
    ];

    await sync.sync([_simpsons]);

    expect(repo.items.keys, ['series-456-s38-e11']);
  });

  test('a failed lookup keeps what is there', () async {
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
    await sync.sync([_simpsons]);

    now = DateTime(2026, 11, 30, 12);
    source.bySeries[456] = null;
    final changed = await sync.sync([_simpsons]);

    expect(changed, isFalse);
    expect(repo.items, hasLength(1));
  });

  test('episodes that already aired stay until cleared', () async {
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
    await sync.sync([_simpsons]);

    now = DateTime(2026, 12, 7, 12);
    source.bySeries[456] = [_ep(11, DateTime(2026, 12, 13))];
    await sync.sync([_simpsons]);

    expect(repo.items.keys.toSet(), {
      'series-456-s38-e10',
      'series-456-s38-e11',
    });
  });

  test('runs at most once a day unless the favorites change', () async {
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
    await sync.sync([_simpsons]);
    final firstCalls = source.calls;

    now = DateTime(2026, 11, 29, 18);
    await sync.sync([_simpsons]);
    expect(source.calls, firstCalls);

    await sync.sync([_simpsons, _other]);
    expect(source.calls, greaterThan(firstCalls));

    now = DateTime(2026, 11, 30, 18);
    final before = source.calls;
    await sync.sync([_simpsons, _other]);
    expect(source.calls, greaterThan(before));
  });

  test('switching favorites off removes every automatic reminder', () async {
    source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
    await sync.sync([_simpsons]);

    repo.prefs = const NotificationPrefs(favoritesEnabled: false);
    final changed = await sync.sync([_simpsons]);

    expect(changed, isTrue);
    expect(repo.items, isEmpty);
  });

  group('ReminderCubit with favorites', () {
    late ReminderCubit cubit;

    setUp(() {
      final noop = _Noop();
      cubit = ReminderCubit(repo, noop, noop, sync, now: () => now);
    });

    tearDown(() => cubit.close());

    test('syncFavorites adds reminders to the state', () async {
      source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];

      await cubit.syncFavorites([_simpsons]);

      expect(cubit.state.reminders, hasLength(1));
      expect(cubit.state.reminders.single.auto, isTrue);
    });

    test('removing an automatic reminder keeps it from coming back', () async {
      source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
      await cubit.syncFavorites([_simpsons]);

      await cubit.remove('series-456-s38-e10');
      await cubit.syncFavorites([_simpsons], force: true);

      expect(cubit.state.reminders, isEmpty);
    });

    test('undoing the removal brings it back for good', () async {
      source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
      await cubit.syncFavorites([_simpsons]);
      final removed = cubit.state.reminders.single;
      await cubit.remove(removed.key);

      await cubit.save(removed);

      expect(cubit.state.reminders, hasLength(1));
      expect(repo.dismissed, isEmpty);
    });

    test('turning the favorites switch off clears automatic reminders', () async {
      source.bySeries[456] = [_ep(10, DateTime(2026, 12, 6))];
      await cubit.syncFavorites([_simpsons]);

      await cubit.savePrefs(const NotificationPrefs(favoritesEnabled: false));

      expect(cubit.state.reminders, isEmpty);
    });
  });
}
