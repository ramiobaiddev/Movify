import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';

abstract interface class ViewingHistoryRepo {
  /// Newest first.
  Future<List<ViewedTitle>> getAll();

  /// Opening a title again moves it to the top instead of duplicating it. The
  /// oldest entries are dropped past a fixed limit.
  Future<void> record(ViewedTitle title);

  Future<void> clear();
}
