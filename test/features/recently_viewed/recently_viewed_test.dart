import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/recently_viewed/data/viewing_history_repo_impl.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';
import 'package:movify/features/recently_viewed/domain/repo/viewing_history_repo.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_cubit.dart';
import 'package:movify/features/recently_viewed/presentation/mappers/viewed_title_mapper.dart';
import 'package:movify/features/recently_viewed/presentation/views/recently_viewed_screen.dart';
import 'package:movify/features/recently_viewed/presentation/widgets/recently_viewed_row.dart';

ViewedTitle _title(int id, {ContentType type = ContentType.movies}) =>
    ViewedTitle(
      id: id,
      contentType: type,
      title: 'Title $id',
      posterPath: '/p$id.jpg',
      rating: 7.5,
      date: '2024-05-01',
    );

class _FailingRepo implements ViewingHistoryRepo {
  @override
  Future<List<ViewedTitle>> getAll() async => [];

  @override
  Future<void> record(ViewedTitle title) async {}

  @override
  Future<void> clear() => throw Exception('disk full');
}

void main() {
  group('ViewingHistoryRepoImpl', () {
    late Directory dir;
    late Box<dynamic> box;

    setUp(() async {
      dir = Directory.systemTemp.createTempSync('viewing_history_test');
      Hive.init(dir.path);
      box = await Hive.openBox<dynamic>('history');
    });

    tearDown(() async {
      await Hive.deleteFromDisk();
      await dir.delete(recursive: true);
    });

    ViewingHistoryRepoImpl repo({int limit = 30}) =>
        ViewingHistoryRepoImpl(openBox: () async => box, limit: limit);

    test('returns newest first and round-trips every field', () async {
      final r = repo();
      await r.record(_title(1));
      await r.record(_title(2, type: ContentType.series));

      final all = await r.getAll();

      expect(all.map((t) => t.id), [2, 1]);
      expect(all.first, _title(2, type: ContentType.series));
    });

    test('opening a title again moves it to the top without a duplicate', () async {
      final r = repo();
      await r.record(_title(1));
      await r.record(_title(2));
      await r.record(_title(1));

      expect((await r.getAll()).map((t) => t.id), [1, 2]);
    });

    test('a movie and a series with the same id are separate entries', () async {
      final r = repo();
      await r.record(_title(5));
      await r.record(_title(5, type: ContentType.series));

      expect(await r.getAll(), hasLength(2));
    });

    test('drops the oldest entries past the limit', () async {
      final r = repo(limit: 3);
      for (var i = 1; i <= 5; i++) {
        await r.record(_title(i));
      }

      expect((await r.getAll()).map((t) => t.id), [5, 4, 3]);
    });

    test('keeps newest when new key sorts alphabetically before existing keys', () async {
      final r = repo(limit: 3);
      await r.record(_title(500));
      await r.record(_title(600));
      await r.record(_title(700));
      await r.record(_title(100));

      expect((await r.getAll()).map((t) => t.id), [100, 700, 600]);
    });

    test('skips records that are not valid entries', () async {
      await box.put('bad', {'id': 'not an int'});
      final r = repo();
      await r.record(_title(1));

      expect((await r.getAll()).map((t) => t.id), [1]);
    });

    test('clear empties the history', () async {
      final r = repo();
      await r.record(_title(1));
      await r.clear();

      expect(await r.getAll(), isEmpty);
    });
  });

  group('ViewingHistoryCubit', () {
    late Directory dir;
    late Box<dynamic> box;

    setUp(() async {
      dir = Directory.systemTemp.createTempSync('viewing_history_cubit_test');
      Hive.init(dir.path);
      box = await Hive.openBox<dynamic>('history');
    });

    tearDown(() async {
      await Hive.deleteFromDisk();
      await dir.delete(recursive: true);
    });

    test('record then clear updates the state', () async {
      final cubit = ViewingHistoryCubit(
        ViewingHistoryRepoImpl(openBox: () async => box),
      );

      await cubit.record(_title(1));
      expect(cubit.state.items.map((t) => t.id), [1]);

      expect(await cubit.clear(), isTrue);
      expect(cubit.state.items, isEmpty);
      await cubit.close();
    });

    test('clear reports failure instead of throwing', () async {
      final cubit = ViewingHistoryCubit(_FailingRepo());

      expect(await cubit.clear(), isFalse);
      await cubit.close();
    });
  });

  group('toViewedTitle', () {
    test('maps movie and series nav data, ignores seasons', () {
      const movie = MovieNavData(
        tmdbId: 7,
        title: 'Heat',
        rating: 8.1,
        date: '1995-12-15',
        posterImage: '/heat.jpg',
        specificId: 7,
      );
      const series = SeriesNavData(
        tmdbId: 9,
        title: 'Dark',
        posterImage: '/dark.jpg',
        specificId: 9,
      );

      expect(movie.toViewedTitle()?.contentType, ContentType.movies);
      expect(movie.toViewedTitle()?.title, 'Heat');
      expect(series.toViewedTitle()?.contentType, ContentType.series);
    });
  });

  group('widgets', () {
    Future<void> pump(
      WidgetTester tester,
      ViewingHistoryCubit cubit,
      Widget child,
    ) => tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: MaterialApp(home: Scaffold(body: child)),
      ),
    );

    testWidgets('the Home row collapses when the history is empty', (
      tester,
    ) async {
      final cubit = ViewingHistoryCubit(_FailingRepo());
      await pump(tester, cubit, const RecentlyViewedRow());

      expect(find.text('Recently viewed'), findsNothing);
      await cubit.close();
    });

    testWidgets('the screen shows the empty state', (tester) async {
      final cubit = ViewingHistoryCubit(_FailingRepo());
      await pump(tester, cubit, const RecentlyViewedScreen());

      expect(find.text('Nothing viewed yet'), findsOneWidget);
      await cubit.close();
    });
  });
}
