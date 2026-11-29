import 'package:hive/hive.dart';
import 'package:movify/core/storage/hive/hive_service.dart';
import 'package:movify/features/recently_viewed/data/viewed_title_map.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';
import 'package:movify/features/recently_viewed/domain/repo/viewing_history_repo.dart';

/// Keeps the last [limit] titles on this device. Entries are keyed by
/// [ViewedTitle.key]; deleting before putting moves a re-opened title to the
/// end of the box, which is the newest.
class ViewingHistoryRepoImpl implements ViewingHistoryRepo {
  ViewingHistoryRepoImpl({
    Future<Box<dynamic>> Function()? openBox,
    this.limit = 30,
  }) : _openBox = openBox ?? HiveService.getViewingHistoryBox;

  final Future<Box<dynamic>> Function() _openBox;
  final int limit;

  @override
  Future<List<ViewedTitle>> getAll() async {
    final box = await _openBox();

    return box.values
        .map(viewedTitleFromMap)
        .whereType<ViewedTitle>()
        .toList()
        .reversed
        .toList();
  }

  @override
  Future<void> record(ViewedTitle title) async {
    final box = await _openBox();
    await box.delete(title.key);
    await box.put(title.key, title.toMap());

    final extra = box.length - limit;
    if (extra > 0) {
      await box.deleteAll(box.keys.take(extra).toList());
    }
  }

  @override
  Future<void> clear() async {
    final box = await _openBox();
    await box.clear();
  }
}
