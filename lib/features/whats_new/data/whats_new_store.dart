import 'package:hive/hive.dart';
import 'package:movify/core/storage/hive/hive_service.dart';

/// Remembers the app version whose "What's new" the user has dealt with.
class WhatsNewStore {
  WhatsNewStore({Future<Box<dynamic>> Function()? openMeta})
    : _openMeta = openMeta ?? HiveService.getMetaDataBox;

  static const _key = 'whats_new_seen_version';

  final Future<Box<dynamic>> Function() _openMeta;

  Future<String?> lastSeen() async {
    final box = await _openMeta();
    final version = box.get(_key);

    return version is String ? version : null;
  }

  Future<void> markSeen(String version) async {
    final box = await _openMeta();
    await box.put(_key, version);
  }
}
