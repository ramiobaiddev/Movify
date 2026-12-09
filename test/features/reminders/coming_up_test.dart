import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';
import 'package:movify/features/reminders/domain/entities/upcoming_episode.dart';
import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/views/coming_up_screen.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_row.dart';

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

  Future<void> pump(WidgetTester tester, Widget child) async {
    repo = _MemoryRepo();
    final noop = _Noop();
    cubit = ReminderCubit(repo, noop, noop, FavoriteReminderSync(repo, _NoSource()));
    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: MaterialApp(home: Scaffold(body: child)),
      ),
    );
  }

  tearDown(() => cubit.close());

  test('a release is out from its day on', () {
    final now = DateTime(2026, 11, 29, 8);

    expect(_reminder(1, DateTime(2026, 11, 30)).isOut(now), isFalse);
    expect(_reminder(1, DateTime(2026, 11, 29)).isOut(now), isTrue);
    expect(_reminder(1, DateTime(2026, 11, 1)).isOut(now), isTrue);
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

  testWidgets('the screen splits coming up from already out', (tester) async {
    await pump(tester, const ComingUpScreen());
    await cubit.save(_reminder(1, tomorrow));
    await cubit.save(_reminder(2, lastWeek));
    await tester.pumpAndSettle();

    expect(find.text('Coming up'), findsOneWidget);
    expect(find.text('Already out'), findsOneWidget);
    expect(find.text('Tap to open details'), findsOneWidget);
    expect(find.textContaining('Tomorrow'), findsOneWidget);
    expect(find.text('Series release'), findsOneWidget);
  });

  testWidgets('the bell removes a reminder and Undo brings it back', (
    tester,
  ) async {
    await pump(tester, const ComingUpScreen());
    await cubit.save(_reminder(1, tomorrow));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Remove reminder'));
    await tester.pumpAndSettle();

    expect(repo.items, isEmpty);
    expect(find.text('No reminders yet'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(repo.items, hasLength(1));
  });
}
