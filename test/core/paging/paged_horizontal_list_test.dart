import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/paging/domain/entites/page_result.dart';
import 'package:movify/core/paging/paged_cubit.dart';
import 'package:movify/core/paging/widgets/paged_horizontal_list.dart';

PagedCubit<int> _cubit() => PagedCubit<int>(
  (page) async => Right(
    PageResult<int>(
      page: page,
      totalPages: 2,
      totalResults: 6,
      results: page == 1 ? [1, 2, 3] : [4, 5, 6],
    ),
  ),
);

Widget _host(PagedCubit<int> cubit) => MaterialApp(
  home: Scaffold(
    body: BlocProvider<PagedCubit<int>>.value(
      value: cubit,
      child: PagedHorizontalList<int>(
        height: 100,
        loadingBuilder: (_) => const Text('loading'),
        itemBuilder: (_, item, _) =>
            SizedBox(width: 80, child: Text('item $item')),
      ),
    ),
  ),
);

Finder get _fades =>
    find.descendant(of: find.byType(Entrance), matching: find.byType(Opacity));

void main() {
  testWidgets('shows the skeleton, then the items', (tester) async {
    final cubit = _cubit();
    await tester.pumpWidget(_host(cubit));
    expect(find.text('loading'), findsOneWidget);

    await cubit.load();
    await tester.pumpAndSettle();

    expect(find.text('loading'), findsNothing);
    expect(find.text('item 1'), findsOneWidget);
    expect(find.text('item 3'), findsOneWidget);
    await cubit.close();
  });

  testWidgets('only the first items get an entrance', (tester) async {
    final cubit = _cubit();
    await tester.pumpWidget(_host(cubit));
    await cubit.load();
    await tester.pumpAndSettle();
    expect(_fades, findsNWidgets(3));

    await cubit.loadMore();
    await tester.pumpAndSettle();

    expect(find.text('item 6'), findsOneWidget);
    expect(_fades, findsNWidgets(3));
    await cubit.close();
  });
}
