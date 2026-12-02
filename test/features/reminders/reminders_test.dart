// import 'dart:io';

// import 'package:flutter_test/flutter_test.dart';
// import 'package:hive/hive.dart';
// import 'package:movify/core/utils/enums/content_type.dart';
// import 'package:movify/features/reminders/data/reminder_payload.dart';
// import 'package:movify/features/reminders/data/reminder_repo_impl.dart';
// import 'package:movify/features/reminders/domain/announcement_topic.dart';
// import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
// import 'package:movify/features/reminders/domain/entities/reminder.dart';
// import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';
// import 'package:movify/features/reminders/domain/entities/upcoming_episode.dart';
// import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
// import 'package:movify/features/reminders/domain/reminder_notifier.dart';
// import 'package:movify/features/reminders/domain/reminder_planner.dart';
// import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';
// import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';

// Reminder _reminder(
//   int id,
//   DateTime release, {
//   ContentType type = ContentType.movies,
//   int? season,
//   int? episode,
// }) => Reminder(
//   id: id,
//   contentType: type,
//   title: 'Title $id',
//   posterPath: '/p$id.jpg',
//   releaseDate: release,
//   seasonNumber: season,
//   episodeNumber: episode,
// );

// class _FakeNotifier implements ReminderNotifier {
//   List<ReminderSlot>? scheduled;
//   int cancelled = 0;

//   @override
//   Future<void> schedule(List<ReminderSlot> slots) async => scheduled = slots;

//   @override
//   Future<void> cancelAll() async => cancelled++;
// }

// class _NoSource implements UpcomingEpisodeSource {
//   @override
//   Future<List<UpcomingEpisode>?> upcoming(int seriesId, DateTime today) async =>
//       const [];
// }

// class _FakeTopic implements AnnouncementTopic {
//   final calls = <bool>[];
//   bool fail = false;

//   @override
//   Future<void> setSubscribed({required bool subscribed}) async {
//     if (fail) {
//       throw Exception('offline');
//     }
//     calls.add(subscribed);
//   }
// }

// void main() {
//   final now = DateTime(2026, 11, 29, 8);
//   const prefs = NotificationPrefs();

//   group('planSlots', () {
//     test('one reminder fires at the chosen time on the release day', () {
//       final slots = planSlots(
//         reminders: [_reminder(1, DateTime(2026, 12, 5))],
//         prefs: prefs,
//         now: now,
//       );

//       expect(slots, hasLength(1));
//       expect(slots.single.fireAt, DateTime(2026, 12, 5, 9));
//       expect(slots.single.daysAhead, 0);
//     });

//     test('releases that fire together still get one slot each', () {
//       final slots = planSlots(
//         reminders: [
//           _reminder(1, DateTime(2026, 12, 5)),
//           _reminder(2, DateTime(2026, 12, 5), type: ContentType.series),
//           _reminder(
//             2,
//             DateTime(2026, 12, 5),
//             type: ContentType.series,
//             season: 2,
//             episode: 5,
//           ),
//         ],
//         prefs: prefs,
//         now: now,
//       );

//       expect(slots, hasLength(3));
//       expect(slots.map((s) => s.notificationId).toSet(), hasLength(3));
//     });

//     test('different days make separate slots, soonest first', () {
//       final slots = planSlots(
//         reminders: [
//           _reminder(1, DateTime(2026, 12, 9)),
//           _reminder(2, DateTime(2026, 12, 5)),
//         ],
//         prefs: prefs,
//         now: now,
//       );

//       expect(slots.map((s) => s.fireAt.day), [5, 9]);
//       expect(slots.first.notificationId, isNot(slots.last.notificationId));
//     });

//     test('one day before moves the time and regroups', () {
//       final slots = planSlots(
//         reminders: [
//           _reminder(1, DateTime(2026, 12, 5)),
//           _reminder(2, DateTime(2026, 12, 6)),
//         ],
//         prefs: prefs.copyWith(remindWhen: RemindWhen.dayBefore),
//         now: now,
//       );

//       expect(slots.map((s) => s.fireAt.day), [4, 5]);
//       expect(slots.first.daysAhead, 1);
//     });

//     test('moves into the previous month and respects the time of day', () {
//       final slots = planSlots(
//         reminders: [_reminder(1, DateTime(2026, 12))],
//         prefs: prefs.copyWith(
//           remindWhen: RemindWhen.dayBefore,
//           hour: 20,
//           minute: 30,
//         ),
//         now: now,
//       );

//       expect(slots.single.fireAt, DateTime(2026, 11, 30, 20, 30));
//     });

//     test('skips reminders whose time has passed', () {
//       final slots = planSlots(
//         reminders: [
//           _reminder(1, DateTime(2026, 11, 29)),
//           _reminder(2, DateTime(2026, 11)),
//         ],
//         prefs: prefs,
//         now: DateTime(2026, 11, 29, 9),
//       );

//       expect(slots, isEmpty);
//     });

//     test('removing one of two leaves the other', () {
//       final both = [
//         _reminder(1, DateTime(2026, 12, 5)),
//         _reminder(2, DateTime(2026, 12, 5)),
//       ];

//       final slots = planSlots(reminders: both.take(1), prefs: prefs, now: now);

//       expect(slots.single.reminder.id, 1);
//     });

//     test('a notification id is the same every time', () {
//       ReminderSlot slot() => planSlots(
//         reminders: [_reminder(1, DateTime(2026, 12, 5))],
//         prefs: prefs,
//         now: now,
//       ).single;

//       expect(slot().notificationId, slot().notificationId);
//     });
//   });

//   group('Reminder', () {
//     test('keys tell a title from each of its episodes', () {
//       final movie = _reminder(1, now);
//       final series = _reminder(1, now, type: ContentType.series);
//       final ep = _reminder(
//         1,
//         now,
//         type: ContentType.series,
//         season: 2,
//         episode: 5,
//       );

//       expect({movie.key, series.key, ep.key}, hasLength(3));
//       expect(ep.label, 'Title 1 S2 E5');
//     });
//   });

//   group('ReminderPayload', () {
//     ReminderSlot slot(Reminder r) =>
//         ReminderSlot(fireAt: now, reminder: r, daysAhead: 0);

//     test('a single reminder opens its title', () {
//       final payload = ReminderPayload.forSlot(slot(_reminder(7, now)));
//       final parsed = ReminderPayload.parse(payload);

//       expect(ReminderPayload.isReminder(payload), isTrue);
//       expect(parsed, isA<OpenTitle>());
//       expect((parsed! as OpenTitle).id, 7);
//       expect(parsed.contentType, ContentType.movies);
//       expect(parsed.isEpisode, isFalse);
//     });

//     test('an episode reminder encodes season and episode', () {
//       final episode = Reminder(
//         id: 42,
//         contentType: ContentType.series,
//         title: 'Severance',
//         posterPath: '/p.jpg',
//         releaseDate: now,
//         seasonNumber: 2,
//         episodeNumber: 5,
//       );
//       final payload = ReminderPayload.forSlot(slot(episode));
//       final parsed = ReminderPayload.parse(payload);

//       expect(ReminderPayload.isReminder(payload), isTrue);
//       expect(parsed, isA<OpenTitle>());
//       final title = parsed! as OpenTitle;
//       expect(title.contentType, ContentType.series);
//       expect(title.id, 42);
//       expect(title.isEpisode, isTrue);
//       expect(title.seasonNumber, 2);
//       expect(title.episodeNumber, 5);
//     });

//     test('digest payloads open the Coming up screen', () {
//       expect(ReminderPayload.parse(ReminderPayload.comingUp), isA<OpenComingUp>());
//     });

//     test('other payloads are ignored', () {
//       expect(ReminderPayload.isReminder('{"type":"message"}'), isFalse);
//       expect(ReminderPayload.parse('reminder:nope:x'), isNull);
//       expect(ReminderPayload.parse(null), isNull);
//     });
//   });

//   group('ReminderRepoImpl', () {
//     late Directory dir;
//     late Box<dynamic> reminders;
//     late Box<dynamic> meta;

//     setUp(() async {
//       dir = Directory.systemTemp.createTempSync('reminders_test');
//       Hive.init(dir.path);
//       reminders = await Hive.openBox<dynamic>('reminders');
//       meta = await Hive.openBox<dynamic>('meta');
//     });

//     tearDown(() async {
//       await Hive.deleteFromDisk();
//       await dir.delete(recursive: true);
//     });

//     ReminderRepoImpl repo() => ReminderRepoImpl(
//       openReminders: () async => reminders,
//       openMeta: () async => meta,
//     );

//     test('round-trips reminders, soonest first, replacing by key', () async {
//       final r = repo();
//       final ep = _reminder(
//         2,
//         DateTime(2026, 12, 3),
//         type: ContentType.series,
//         season: 2,
//         episode: 5,
//       );
//       await r.save(_reminder(1, DateTime(2026, 12, 9)));
//       await r.save(ep);
//       await r.save(_reminder(1, DateTime(2026, 12, 12)));

//       final all = await r.getAll();

//       expect(all.map((x) => x.id), [2, 1]);
//       expect(all.first, ep);
//       expect(all.last.releaseDate, DateTime(2026, 12, 12));
//     });

//     test('remove deletes one reminder', () async {
//       final r = repo();
//       final one = _reminder(1, DateTime(2026, 12, 9));
//       await r.save(one);
//       await r.remove(one.key);

//       expect(await r.getAll(), isEmpty);
//     });

//     test('skips records that are not valid reminders', () async {
//       await reminders.put('bad', {'id': 'x'});

//       expect(await repo().getAll(), isEmpty);
//     });

//     test('preferences default, save and reload', () async {
//       final r = repo();
//       expect(await r.getPrefs(), const NotificationPrefs());

//       const changed = NotificationPrefs(
//         remindersEnabled: false,
//         announcementsEnabled: false,
//         remindWhen: RemindWhen.dayBefore,
//         hour: 18,
//         minute: 45,
//       );
//       await r.savePrefs(changed);

//       expect(await r.getPrefs(), changed);
//     });
//   });

//   group('ReminderCubit', () {
//     late Directory dir;
//     late Box<dynamic> reminders;
//     late Box<dynamic> meta;
//     late _FakeNotifier notifier;
//     late _FakeTopic topic;
//     late ReminderCubit cubit;

//     setUp(() async {
//       dir = Directory.systemTemp.createTempSync('reminder_cubit_test');
//       Hive.init(dir.path);
//       reminders = await Hive.openBox<dynamic>('reminders');
//       meta = await Hive.openBox<dynamic>('meta');
//       notifier = _FakeNotifier();
//       topic = _FakeTopic();
//       final repo = ReminderRepoImpl(
//         openReminders: () async => reminders,
//         openMeta: () async => meta,
//       );
//       cubit = ReminderCubit(
//         repo,
//         notifier,
//         topic,
//         FavoriteReminderSync(repo, _NoSource()),
//         now: () => now,
//       );
//     });

//     tearDown(() async {
//       await cubit.close();
//       await Hive.deleteFromDisk();
//       await dir.delete(recursive: true);
//     });

//     test('save rebuilds the schedule, remove rebuilds it again', () async {
//       final a = _reminder(1, DateTime(2026, 12, 5));
//       await cubit.save(a);
//       await cubit.save(_reminder(2, DateTime(2026, 12, 5)));

//       expect(cubit.state.has(a.key), isTrue);
//       expect(notifier.scheduled, hasLength(2));

//       await cubit.remove(a.key);

//       expect(cubit.state.has(a.key), isFalse);
//       expect(notifier.scheduled, hasLength(1));
//     });

//     test('changing the time moves every slot', () async {
//       await cubit.save(_reminder(1, DateTime(2026, 12, 5)));
//       await cubit.savePrefs(const NotificationPrefs(hour: 20));

//       expect(notifier.scheduled!.single.fireAt, DateTime(2026, 12, 5, 20));
//     });

//     test(
//       'turning reminders off cancels the schedule but keeps the list',
//       () async {
//         await cubit.save(_reminder(1, DateTime(2026, 12, 5)));
//         await cubit.savePrefs(const NotificationPrefs(remindersEnabled: false));

//         expect(notifier.cancelled, 1);
//         expect(cubit.state.reminders, hasLength(1));
//       },
//     );

//     test('load repairs the schedule from what is saved', () async {
//       await cubit.save(_reminder(1, DateTime(2026, 12, 5)));
//       notifier.scheduled = null;

//       await cubit.load();

//       expect(notifier.scheduled, hasLength(1));
//     });

//     test('load subscribes to announcements by default', () async {
//       await cubit.load();

//       expect(topic.calls, [true]);
//     });

//     test('only an announcements change touches the topic', () async {
//       await cubit.load();
//       await cubit.savePrefs(const NotificationPrefs(hour: 20));
//       await cubit.savePrefs(
//         const NotificationPrefs(announcementsEnabled: false),
//       );

//       expect(topic.calls, [true, false]);
//     });

//     test('a topic failure does not break loading', () async {
//       topic.fail = true;
//       await cubit.save(_reminder(1, DateTime(2026, 12, 5)));
//       await cubit.load();

//       expect(cubit.state.reminders, hasLength(1));
//     });
//   });
// }
