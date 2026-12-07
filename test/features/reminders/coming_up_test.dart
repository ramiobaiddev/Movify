import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/theme/movify_theme.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';
import 'package:movify/features/reminders/domain/entities/upcoming_episode.dart';
import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';
import 'package:movify/features/reminders/presentation/core/coming_up_groups.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/views/coming_up_screen.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_row.dart';

import 'notification_access_fakes.dart';

class _MemoryRepo implements ReminderRepo {
  final items = <String, Reminder>{};

  @override
  Future<List<Reminder>> getAll() async => items.values.toList();

  @override
  Future<void> save(Reminder reminder) async => items[reminder.key] = reminder;

  @override
  Future<void> remove(String key) async => items.remove(key);

  @override
  Future<NotificationPrefs> getPrefs() async => const NotificationPrefs();

  final dismissed = <String>{};
  FavoriteSyncState? syncState;

  @override
  Future<Set<String>> getDismissed() async => {...dismissed};

  @override
  Future<void> dismiss(String key) async => dismissed.add(key);

  @override
  Future<void> undismiss(String key) async => dismissed.remove(key);

  @override
  Future<FavoriteSyncState?> getSyncState() async => syncState;

  @override
  Future<void> saveSyncState(FavoriteSyncState state) async => syncState = state;

  @override
  Future<void> savePrefs(NotificationPrefs prefs) async {}
  DateTime? releasesSeen;

  @override
  Future<DateTime?> getReleasesLastSeen() async => releasesSeen;

  @override
  Future<void> markReleasesSeen(DateTime at) async => releasesSeen = at;
}

class _Noop implements ReminderNotifier, AnnouncementTopic {
  @override
  Future<void> schedule(List<ReminderSlot> slots) async {}

  @override
  Future<void> cancelAll() async {}

  @override
  Future<void> setSubscribed({required bool subscribed}) async {}
}

class _NoSource implements UpcomingEpisodeSource {
  @override
  Future<List<UpcomingEpisode>?> upcoming(int seriesId, DateTime today) async =>
      const [];
}

Reminder _reminder(int id, DateTime release, {int? season, int? episode}) =>
    Reminder(
      id: id,
      contentType: ContentType.series,
      title: 'Show $id',
      posterPath: '',
      releaseDate: release,
      seasonNumber: season,
      episodeNumber: episode,
    );

void main() {
  final today = DateTime.now();
  final tomorrow = DateTime(today.year, today.month, today.day + 1);
  final lastWeek = DateTime(today.year, today.month, today.day - 7);

  late _MemoryRepo repo;
  late ReminderCubit cubit;
  late NotificationAccessCubit access;

  var pumpGranted = true;

  Future<void> pump(WidgetTester tester, Widget child) async {
    repo = _MemoryRepo();
    final noop = _Noop();
    access = accessCubit(granted: pumpGranted);
    cubit = ReminderCubit(repo, noop, noop, FavoriteReminderSync(repo, _NoSource()));
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: cubit),
          BlocProvider.value(value: access),
        ],
        child: MaterialApp(
          theme: MovifyTheme.dark(),
          home: Scaffold(body: child),
        ),
      ),
    );
  }

  tearDown(() {
    pumpGranted = true;
    cubit.close();
    access.close();
  });

  test('a release is out once its day has passed', () {
    final now = DateTime(2026, 11, 29, 8);

    expect(_reminder(1, DateTime(2026, 11, 30)).isOut(now), isFalse);
    expect(_reminder(1, DateTime(2026, 11, 29)).isOut(now), isFalse);
    expect(_reminder(1, DateTime(2026, 11, 28)).isOut(now), isTrue);
    expect(_reminder(1, DateTime(2026, 11)).isOut(now), isTrue);
  });

  testWidgets('the Home row collapses with no upcoming reminders', (
    tester,
  ) async {
    await pump(tester, const ComingUpRow());
    await cubit.save(_reminder(1, lastWeek));
    await tester.pump();

    expect(find.text('Coming up for you'), findsNothing);
  });

  testWidgets('the Home row counts upcoming reminders', (tester) async {
    await pump(tester, const ComingUpRow());
    await cubit.save(_reminder(1, tomorrow));
    await cubit.save(_reminder(2, tomorrow, season: 2, episode: 5));
    await cubit.save(_reminder(3, lastWeek));
    await tester.pump();

    expect(find.text('Coming up for you'), findsOneWidget);
    expect(find.textContaining('Reminders · 2'), findsOneWidget);
    expect(find.text('Show 2 S2 E5'), findsOneWidget);
    expect(find.text('Show 3'), findsNothing);
  });

  testWidgets('the screen groups by date and collapses already out', (
    tester,
  ) async {
    await pump(tester, const ComingUpScreen());
    await cubit.save(_reminder(1, tomorrow));
    await cubit.save(_reminder(2, lastWeek));
    await tester.pumpAndSettle();

    expect(find.text('Tomorrow'), findsOneWidget);
    expect(find.text('Show 1'), findsOneWidget);
    expect(find.text('Already out · 1'), findsOneWidget);
    expect(find.text('Show 2'), findsNothing);

    await tester.tap(find.text('Already out · 1'));
    await tester.pumpAndSettle();

    expect(find.text('Show 2'), findsOneWidget);
  });

  testWidgets('episodes of one series fold into a row that expands', (
    tester,
  ) async {
    await pump(tester, const ComingUpScreen());
    await cubit.save(_reminder(7, tomorrow, season: 2, episode: 5));
    await cubit.save(
      _reminder(7, tomorrow.add(const Duration(days: 7)), season: 2, episode: 6),
    );
    await tester.pumpAndSettle();

    expect(find.text('+1'), findsOneWidget);
    expect(find.textContaining('Next: S2 E5'), findsOneWidget);
    expect(find.text('S2 E6'), findsNothing);

    await tester.tap(find.text('+1'));
    await tester.pumpAndSettle();

    expect(find.text('S2 E5'), findsOneWidget);
    expect(find.text('S2 E6'), findsOneWidget);
  });

  testWidgets('swiping a row removes it and Undo brings it back', (
    tester,
  ) async {
    await pump(tester, const ComingUpScreen());
    await cubit.save(_reminder(1, tomorrow));
    await tester.pumpAndSettle();

    await tester.drag(find.text('Show 1'), const Offset(-600, 0));
    await tester.pumpAndSettle();

    expect(repo.items, isEmpty);
    expect(find.text('No reminders yet'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(repo.items, hasLength(1));
    expect(find.text('Show 1'), findsOneWidget);
  });

  test('grouping buckets by day and folds series by their next episode', () {
    final now = DateTime(2026, 12, 1, 8);
    DateTime day(int n) => DateTime(2026, 12, 1 + n);
    final sections = groupComingUp([
      _reminder(1, day(0)),
      _reminder(2, day(1)),
      _reminder(3, day(3), season: 1, episode: 2),
      _reminder(3, day(3), season: 1, episode: 1),
      _reminder(3, day(10), season: 1, episode: 3),
      _reminder(4, day(20)),
    ], now);

    expect(sections.map((s) => s.bucket), DateBucket.values);
    final week = sections[2].entries.single as SeriesEntry;
    expect(week.episodes.map((r) => r.episodeNumber), [1, 2, 3]);
    expect(sections[3].entries, hasLength(1));
  });

  testWidgets('the Home row warns when notifications are off', (tester) async {
    pumpGranted = false;
    await pump(tester, const ComingUpRow());
    await access.refresh();
    await cubit.save(_reminder(1, tomorrow));
    await tester.pump();

    expect(find.text('Notifications are off · Turn on'), findsOneWidget);
  });

  testWidgets('no warning while notifications are on', (tester) async {
    await pump(tester, const ComingUpRow());
    await access.refresh();
    await cubit.save(_reminder(1, tomorrow));
    await tester.pump();

    expect(find.textContaining('Notifications are off'), findsNothing);
  });
}
