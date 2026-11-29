import 'package:hive/hive.dart';
import 'package:movify/core/storage/hive/hive_service.dart';
import 'package:movify/features/recently_viewed/data/viewed_title_map.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';
import 'package:movify/features/recently_viewed/domain/repo/viewing_history_repo.dart';

/// Keeps the last [limit] titles on this device, ordered by `viewedAt`
/// descending (newest first).
class ViewingHistoryRepoImpl implements ViewingHistoryRepo {
  ViewingHistoryRepoImpl({
    Future<Box<dynamic>> Function()? openBox,
    this.limit = 30,
  }) : _openBox = openBox ?? HiveService.getViewingHistoryBox;

  final Future<Box<dynamic>> Function() _openBox;
  final int limit;
  int _lastTimestamp = 0;

  int _nextTimestamp() {
    final now = DateTime.now().microsecondsSinceEpoch;
    _lastTimestamp = now > _lastTimestamp ? now : _lastTimestamp + 1;
    return _lastTimestamp;
  }

  @override
  Future<List<ViewedTitle>> getAll() async {
    final box = await _openBox();
    final entries = <(int, ViewedTitle)>[];
    for (final raw in box.values) {
      final title = viewedTitleFromMap(raw);
      if (title != null) {
        entries.add((viewedAtFromMap(raw), title));
      }
    }
    entries.sort((a, b) => b.$1.compareTo(a.$1));
    return entries.map((e) => e.$2).toList();
  }

  @override
  Future<void> record(ViewedTitle title) async {
    final box = await _openBox();
    await box.put(title.key, title.toMap(viewedAt: _nextTimestamp()));

    final extra = box.length - limit;
    if (extra > 0) {
      final keysByOldest = box.keys.toList()
        ..sort(
          (a, b) => viewedAtFromMap(
            box.get(a),
          ).compareTo(viewedAtFromMap(box.get(b))),
        );
      await box.deleteAll(keysByOldest.take(extra).toList());
    }
  }

  @override
  Future<void> clear() async {
    final box = await _openBox();
    await box.clear();
  }
}
