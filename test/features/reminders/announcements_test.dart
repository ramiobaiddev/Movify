import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/features/reminders/data/announcement_repo_impl.dart';
import 'package:movify/features/reminders/domain/entities/announcement.dart';
import 'package:movify/features/reminders/domain/repo/announcement_repo.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_state.dart';
import 'package:movify/features/reminders/presentation/widgets/announcements_tab.dart';

class _FakeRepo implements AnnouncementRepo {
  _FakeRepo(this.items, {this.lastSeen});

  List<Announcement> items;
  DateTime? lastSeen;
  bool fail = false;

  @override
  Future<List<Announcement>> fetch() async {
    if (fail) {
      throw Exception('offline');
    }

    return items;
  }

  @override
  Future<DateTime?> getLastSeen() async => lastSeen;

  @override
  Future<void> markSeen(DateTime createdAt) async => lastSeen = createdAt;
}

Announcement _announcement(String id, DateTime at) =>
    Announcement(id: id, title: 'New: $id', body: 'Body of $id', createdAt: at);

void main() {
  final older = DateTime(2026, 11, 3);
  final newer = DateTime(2026, 11, 20);

  group('announcementFromMap', () {
    test('reads a valid document', () {
      final a = announcementFromMap('1', {
        'title': 'Where to watch',
        'body': 'See which services have your titles.',
        'createdAt': Timestamp.fromDate(newer),
      });

      expect(a?.title, 'Where to watch');
      expect(a?.createdAt, newer);
    });

    test('skips a document with a missing field', () {
      expect(announcementFromMap('1', {'title': 'No body'}), isNull);
    });
  });

  group('AnnouncementsCubit', () {
    test('unread until the newest one has been seen', () async {
      final repo = _FakeRepo([_announcement('b', newer), _announcement('a', older)]);
      final cubit = AnnouncementsCubit(repo);

      await cubit.load();
      expect(cubit.state.hasUnread, isTrue);

      await cubit.markSeen();
      expect(cubit.state.hasUnread, isFalse);
      expect(repo.lastSeen, newer);
      await cubit.close();
    });

    test('a newer announcement after the last seen one is unread', () async {
      final repo = _FakeRepo([_announcement('b', newer)], lastSeen: older);
      final cubit = AnnouncementsCubit(repo);

      await cubit.load();

      expect(cubit.state.hasUnread, isTrue);
      await cubit.close();
    });

    test('counts every announcement newer than the last seen one', () async {
      final newest = DateTime(2026, 11, 25);
      final repo = _FakeRepo([
        _announcement('c', newest),
        _announcement('b', newer),
        _announcement('a', older),
      ], lastSeen: older);
      final cubit = AnnouncementsCubit(repo);

      await cubit.load();
      expect(cubit.state.unreadCount, 2);

      await cubit.markSeen();
      expect(cubit.state.unreadCount, 0);
      expect(repo.lastSeen, newest);
      await cubit.close();
    });

    test('everything is unread before anything has been seen', () async {
      final repo = _FakeRepo([_announcement('b', newer), _announcement('a', older)]);
      final cubit = AnnouncementsCubit(repo);

      await cubit.load();

      expect(cubit.state.unreadCount, 2);
      await cubit.close();
    });

    test('nothing is unread when there are no announcements', () async {
      final cubit = AnnouncementsCubit(_FakeRepo([]));

      await cubit.load();

      expect(cubit.state.hasUnread, isFalse);
      expect(cubit.state.status, AnnouncementsStatus.loaded);
      await cubit.close();
    });

    test('a failed load is an error state, not a crash', () async {
      final repo = _FakeRepo([])..fail = true;
      final cubit = AnnouncementsCubit(repo);

      await cubit.load();

      expect(cubit.state.status, AnnouncementsStatus.error);
      await cubit.close();
    });
  });

  group('AnnouncementsTab', () {
    Future<AnnouncementsCubit> pump(
      WidgetTester tester,
      _FakeRepo repo,
    ) async {
      final cubit = AnnouncementsCubit(repo);
      await tester.pumpWidget(
        BlocProvider.value(
          value: cubit,
          child: const MaterialApp(home: Scaffold(body: AnnouncementsTab())),
        ),
      );

      return cubit;
    }

    testWidgets('lists announcements and marks them seen', (tester) async {
      final repo = _FakeRepo([_announcement('b', newer), _announcement('a', older)]);
      final cubit = await pump(tester, repo);

      await cubit.load();
      await tester.pumpAndSettle();

      expect(find.text('New: b'), findsOneWidget);
      expect(find.text('20 Nov'), findsOneWidget);
      expect(cubit.state.hasUnread, isFalse);
      await cubit.close();
    });

    testWidgets('shows an empty message', (tester) async {
      final cubit = await pump(tester, _FakeRepo([]));

      await cubit.load();
      await tester.pumpAndSettle();

      expect(find.text('No announcements yet'), findsOneWidget);
      await cubit.close();
    });

    testWidgets('shows an error with a retry', (tester) async {
      final repo = _FakeRepo([])..fail = true;
      final cubit = await pump(tester, repo);

      await cubit.load();
      await tester.pumpAndSettle();
      expect(find.text('Could not load announcements'), findsOneWidget);

      repo
        ..fail = false
        ..items = [_announcement('a', older)];
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();

      expect(find.text('New: a'), findsOneWidget);
      await cubit.close();
    });
  });
}
