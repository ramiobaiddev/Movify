// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:movify/core/design_system/design_system.dart';
// import 'package:movify/core/utils/enums/content_type.dart';
// import 'package:movify/features/reminders/domain/announcement_topic.dart';
// import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
// import 'package:movify/features/reminders/domain/entities/reminder.dart';
// import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';
// import 'package:movify/features/reminders/domain/entities/upcoming_episode.dart';
// import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
// import 'package:movify/features/reminders/domain/reminder_notifier.dart';
// import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
// import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';
// import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
// import 'package:movify/features/reminders/presentation/widgets/reminder_section.dart';

// class _MemoryRepo implements ReminderRepo {
//   final items = <String, Reminder>{};
//   NotificationPrefs prefs = const NotificationPrefs();

//   @override
//   Future<List<Reminder>> getAll() async => items.values.toList();

//   @override
//   Future<void> save(Reminder reminder) async => items[reminder.key] = reminder;

//   @override
//   Future<void> remove(String key) async => items.remove(key);

//   @override
//   Future<NotificationPrefs> getPrefs() async => prefs;

//   @override
//   final dismissed = <String>{};
//   FavoriteSyncState? syncState;

//   @override
//   Future<Set<String>> getDismissed() async => {...dismissed};

//   @override
//   Future<void> dismiss(String key) async => dismissed.add(key);

//   @override
//   Future<void> undismiss(String key) async => dismissed.remove(key);

//   @override
//   Future<FavoriteSyncState?> getSyncState() async => syncState;

//   @override
//   Future<void> saveSyncState(FavoriteSyncState state) async =>
//       syncState = state;

//   @override
//   Future<void> savePrefs(NotificationPrefs prefs) async => this.prefs = prefs;
// }

// class _NoopNotifier implements ReminderNotifier {
//   @override
//   Future<void> schedule(List<ReminderSlot> slots) async {}

//   @override
//   Future<void> cancelAll() async {}
// }

// class _NoopTopic implements AnnouncementTopic {
//   @override
//   Future<void> setSubscribed({required bool subscribed}) async {}
// }

// class _NoSource implements UpcomingEpisodeSource {
//   @override
//   Future<List<UpcomingEpisode>?> upcoming(int seriesId, DateTime today) async =>
//       const [];
// }

// final _reminder = Reminder(
//   id: 1,
//   contentType: ContentType.movies,
//   title: 'Spider-man: brand new',
//   posterPath: '/p.jpg',
//   releaseDate: DateTime(2099, 11, 25),
// );

// void main() {
//   late _MemoryRepo repo;
//   late ReminderCubit cubit;

//   Future<void> pump(
//     WidgetTester tester, {
//     bool granted = true,
//     Reminder reminder = _reminder,
//   }) async {
//     repo = _MemoryRepo();
//     cubit = ReminderCubit(
//       repo,
//       _NoopNotifier(),
//       _NoopTopic(),
//       FavoriteReminderSync(repo, _NoSource()),
//     );
//     await cubit.load();
//     await tester.pumpWidget(
//       BlocProvider.value(
//         value: cubit,
//         child: MaterialApp(
//           home: Scaffold(
//             body: ReminderSection(
//               reminder: reminder,
//               requestPermission: () async => granted,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   tearDown(() => cubit.close());

//   testWidgets('Remind me is hidden once the reminder time has passed', (
//     tester,
//   ) async {
//     await pump(
//       tester,
//       reminder: Reminder(
//         id: 2,
//         contentType: ContentType.movies,
//         title: 'Already out',
//         posterPath: '/p.jpg',
//         releaseDate: DateTime(2020),
//       ),
//     );

//     expect(find.text('Remind me'), findsNothing);
//   });

//   testWidgets('Remind me saves the reminder and shows when it will fire', (
//     tester,
//   ) async {
//     await pump(tester);
//     expect(find.text('Remind me'), findsOneWidget);

//     await tester.tap(find.text('Remind me'));
//     await tester.pumpAndSettle();

//     expect(repo.items.keys, [_reminder.key]);
//     expect(find.text('Reminder on'), findsOneWidget);
//     expect(
//       find.textContaining("We'll notify you on Nov 25 at"),
//       findsOneWidget,
//     );
//     expect(find.text('Change'), findsOneWidget);
//   });

//   testWidgets('the label cross-fades instead of jumping', (tester) async {
//     await pump(tester);

//     await tester.tap(find.text('Remind me'));
//     await tester.pump();
//     await tester.pump(Motion.quick);

//     expect(find.text('Remind me'), findsOneWidget);
//     expect(find.text('Reminder on'), findsOneWidget);

//     await tester.pumpAndSettle();
//     expect(find.text('Remind me'), findsNothing);
//     expect(find.text('Reminder on'), findsOneWidget);
//   });

//   testWidgets('tapping again removes it', (tester) async {
//     await pump(tester);
//     await tester.tap(find.text('Remind me'));
//     await tester.pumpAndSettle();

//     await tester.tap(find.text('Reminder on'));
//     await tester.pumpAndSettle();

//     expect(repo.items, isEmpty);
//     expect(find.text('Remind me'), findsOneWidget);
//   });

//   testWidgets('a denied permission still saves and says what to do', (
//     tester,
//   ) async {
//     await pump(tester, granted: false);

//     await tester.tap(find.text('Remind me'));
//     await tester.pumpAndSettle();

//     expect(repo.items, isNotEmpty);
//     expect(
//       find.text('Allow notifications to get this reminder.'),
//       findsOneWidget,
//     );
//   });

//   testWidgets('reminders turned off in settings are called out', (
//     tester,
//   ) async {
//     await pump(tester);
//     await cubit.save(_reminder);
//     await cubit.savePrefs(const NotificationPrefs(remindersEnabled: false));
//     await tester.pumpAndSettle();

//     expect(find.textContaining('Reminders are off'), findsOneWidget);
//     expect(find.text('Turn on'), findsOneWidget);
//   });

//   testWidgets('a moved release date rewrites the saved reminder', (
//     tester,
//   ) async {
//     await pump(tester);
//     await cubit.save(
//       Reminder(
//         id: 1,
//         contentType: ContentType.movies,
//         title: _reminder.title,
//         posterPath: '/p.jpg',
//         releaseDate: DateTime(2099, 11),
//       ),
//     );

//     await tester.pumpWidget(
//       BlocProvider.value(
//         value: cubit,
//         child: MaterialApp(
//           home: Scaffold(body: ReminderSection(reminder: _reminder)),
//         ),
//       ),
//     );
//     await tester.pumpAndSettle();

//     expect(repo.items[_reminder.key]!.releaseDate, DateTime(2099, 11, 25));
//   });
// }
