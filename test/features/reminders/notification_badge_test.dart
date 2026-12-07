import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movify/core/design_system/components/count_badge.dart';
import 'package:movify/core/design_system/theme/movify_theme.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/domain/unseen_releases.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';

class _MockRepo extends Mock implements ReminderRepo {}

class _MockNotifier extends Mock implements ReminderNotifier {}

class _MockTopic extends Mock implements AnnouncementTopic {}

class _MockSync extends Mock implements FavoriteReminderSync {}

Reminder _reminder(int id, DateTime release) => Reminder(
  id: id,
  contentType: ContentType.movies,
  title: 'Movie $id',
  posterPath: '',
  releaseDate: release,
);

void main() {
  const prefs = NotificationPrefs();
  final dayBefore = prefs.copyWith(remindWhen: RemindWhen.dayBefore);
  final now = DateTime(2026, 11, 29, 12);

  group('CountBadge', () {
    test('shows the number up to 9 and +9 above it', () {
      expect(CountBadge.labelFor(1), '1');
      expect(CountBadge.labelFor(9), '9');
      expect(CountBadge.labelFor(10), '+9');
      expect(CountBadge.labelFor(120), '+9');
    });

    testWidgets('draws the label, and nothing for zero', (tester) async {
      Future<void> pump(int count) => tester.pumpWidget(
        MaterialApp(
          theme: MovifyTheme.dark(),
          home: Scaffold(body: CountBadge(count: count)),
        ),
      );

      await pump(12);
      expect(find.text('+9'), findsOneWidget);

      await pump(3);
      expect(find.text('3'), findsOneWidget);

      await pump(0);
      expect(find.byType(Text), findsNothing);
    });
  });

  group('a release arriving', () {
    final release = DateTime(2026, 11, 29);

    test('on the day, once the reminder time has passed', () {
      final reminder = _reminder(1, release);

      expect(reminder.hasArrived(DateTime(2026, 11, 29, 8), prefs), isFalse);
      expect(reminder.hasArrived(DateTime(2026, 11, 29, 9), prefs), isTrue);
      expect(reminder.hasArrived(DateTime(2026, 11, 30), prefs), isTrue);
    });

    test('with a day-before reminder, at the start of the release day', () {
      final reminder = _reminder(1, release);

      expect(reminder.arrivedAt(dayBefore), release);
      expect(reminder.hasArrived(DateTime(2026, 11, 28, 20), dayBefore), isFalse);
      expect(reminder.hasArrived(DateTime(2026, 11, 29), dayBefore), isTrue);
    });
  });

  group('countUnseenReleases', () {
    final reminders = [
      _reminder(1, DateTime(2026, 11, 20)),
      _reminder(2, DateTime(2026, 11, 25)),
      _reminder(3, DateTime(2026, 12, 5)),
    ];

    int count(DateTime? lastSeen) => countUnseenReleases(
      reminders: reminders,
      prefs: prefs,
      now: now,
      lastSeen: lastSeen,
    );

    test('counts every arrived release before the tab was ever opened', () {
      expect(count(null), 2);
    });

    test('counts only the ones that arrived after the last visit', () {
      expect(count(DateTime(2026, 11, 22)), 1);
      expect(count(DateTime(2026, 11, 28)), 0);
    });

    test('knows when the next release arrives', () {
      expect(
        nextArrival(reminders: reminders, prefs: prefs, now: now),
        DateTime(2026, 12, 5, 9),
      );
      expect(
        nextArrival(reminders: reminders, prefs: prefs, now: DateTime(2027)),
        isNull,
      );
    });
  });

  group('ReminderCubit unseen releases', () {
    late _MockRepo repo;
    late ReminderCubit cubit;

    setUpAll(() => registerFallbackValue(DateTime(2026)));

    ReminderCubit build({DateTime? lastSeen}) {
      repo = _MockRepo();
      final notifier = _MockNotifier();
      final topic = _MockTopic();
      when(repo.getAll).thenAnswer(
        (_) async => [
          _reminder(1, DateTime(2026, 11, 25)),
          _reminder(2, DateTime(2026, 11, 28)),
          _reminder(3, DateTime(2026, 12, 5)),
        ],
      );
      when(repo.getPrefs).thenAnswer((_) async => prefs);
      when(repo.getReleasesLastSeen).thenAnswer((_) async => lastSeen);
      when(() => repo.markReleasesSeen(any())).thenAnswer((_) async {});
      when(() => notifier.schedule(any())).thenAnswer((_) async {});
      when(notifier.cancelAll).thenAnswer((_) async {});
      when(
        () => topic.setSubscribed(subscribed: any(named: 'subscribed')),
      ).thenAnswer((_) async {});

      return ReminderCubit(repo, notifier, topic, _MockSync(), now: () => now);
    }

    tearDown(() => cubit.close());

    test('loads with the arrived releases unseen', () async {
      cubit = build();
      expect(cubit.state.isLoading, isTrue);

      await cubit.load();

      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.unseenReleases, 2);
    });

    test('opening Releases clears the count and remembers the visit', () async {
      cubit = build();
      await cubit.load();

      await cubit.markReleasesSeen();

      expect(cubit.state.unseenReleases, 0);
      expect(cubit.state.releasesLastSeen, now);
      verify(() => repo.markReleasesSeen(now)).called(1);
    });

    test('a saved visit hides what it already covered', () async {
      cubit = build(lastSeen: DateTime(2026, 11, 26));

      await cubit.load();

      expect(cubit.state.unseenReleases, 1);
    });
  });
}
