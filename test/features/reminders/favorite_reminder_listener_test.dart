// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:movify/core/utils/enums/content_type.dart';
// import 'package:movify/features/favorite/domain/entities/favorite_entity.dart';
// import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
// import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
// import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
// import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
// import 'package:movify/features/reminders/presentation/widgets/favorite_reminder_listener.dart';

// class _FakeFavoriteCubit extends Cubit<FavoriteState> implements FavoriteCubit {
//   _FakeFavoriteCubit(super.initial);

//   @override
//   dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
// }

// class _FakeReminderCubit extends Cubit<Object> implements ReminderCubit {
//   _FakeReminderCubit() : super(0);

//   final calls = <List<FavoriteSeries>>[];

//   @override
//   Future<void> syncFavorites(
//     List<FavoriteSeries> favorites, {
//     bool force = false,
//   }) async => calls.add(favorites);

//   @override
//   dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
// }

// FavoriteEntity _favorite(int id, ContentType type) => FavoriteEntity(
//   specificId: id,
//   contentType: type,
//   title: 'Title $id',
//   posterImage: '/p.jpg',
//   backdropImage: '/b.jpg',
//   genres: const [],
//   date: '',
//   rating: 0,
//   tmbdId: id,
// );

// void main() {
//   late _FakeFavoriteCubit favorites;
//   late _FakeReminderCubit reminders;

//   Future<void> pump(WidgetTester tester, FavoriteState initial) async {
//     favorites = _FakeFavoriteCubit(initial);
//     reminders = _FakeReminderCubit();
//     await tester.pumpWidget(
//       MultiBlocProvider(
//         providers: [
//           BlocProvider<FavoriteCubit>.value(value: favorites),
//           BlocProvider<ReminderCubit>.value(value: reminders),
//         ],
//         child: const MaterialApp(
//           home: FavoriteReminderListener(child: SizedBox()),
//         ),
//       ),
//     );
//   }

//   testWidgets('syncs favorite series that were already loaded', (tester) async {
//     await pump(
//       tester,
//       FavoriteLoaded(
//         items: [
//           _favorite(1, ContentType.series),
//           _favorite(2, ContentType.movies),
//         ],
//         currentUserId: 'guest',
//       ),
//     );

//     expect(reminders.calls, hasLength(1));
//     expect(reminders.calls.single.map((s) => s.id), [1]);
//   });

//   testWidgets('syncs again when the favorites change', (tester) async {
//     await pump(tester, const FavoriteLoading());
//     expect(reminders.calls, isEmpty);

//     favorites.emit(
//       FavoriteLoaded(
//         items: [_favorite(5, ContentType.series)],
//         currentUserId: 'guest',
//       ),
//     );
//     await tester.pump();

//     expect(reminders.calls.single.single.id, 5);
//   });

//   testWidgets('syncs when the app returns to the foreground', (tester) async {
//     await pump(
//       tester,
//       FavoriteLoaded(
//         items: [_favorite(1, ContentType.series)],
//         currentUserId: 'guest',
//       ),
//     );
//     expect(reminders.calls, hasLength(1));

//     tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
//     tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);

//     expect(reminders.calls, hasLength(2));
//   });

//   testWidgets('does nothing before the favorites have loaded', (tester) async {
//     await pump(tester, const FavoriteInitial());

//     tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);

//     expect(reminders.calls, isEmpty);
//   });
// }
