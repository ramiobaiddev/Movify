import 'package:hive/hive.dart';
import 'package:movify/core/storage/hive/hive_service.dart';

/// Remembers when the user was last shown the "allow notifications" sheet, so
/// the app does not nag.
class NotificationPromptStore {
  NotificationPromptStore({Future<Box<dynamic>> Function()? openMeta})
    : _openMeta = openMeta ?? HiveService.getMetaDataBox;

  static const _key = 'notification_prompted_at';

  final Future<Box<dynamic>> Function() _openMeta;

  Future<DateTime?> lastPrompted() async {
    final box = await _openMeta();
    final millis = box.get(_key);

    return millis is int ? DateTime.fromMillisecondsSinceEpoch(millis) : null;
  }

  Future<void> markPrompted(DateTime at) async {
    final box = await _openMeta();
    await box.put(_key, at.millisecondsSinceEpoch);
  }
}
