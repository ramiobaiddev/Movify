import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:movify/core/storage/hive/hive_service.dart';
import 'package:movify/features/reminders/domain/entities/announcement.dart';
import 'package:movify/features/reminders/domain/repo/announcement_repo.dart';

/// Reads the read-only `announcements` collection, newest first. Each
/// document has a `title`, a `body` and a `createdAt` timestamp.
class AnnouncementRepoImpl implements AnnouncementRepo {
  AnnouncementRepoImpl(
    this._firestore, {
    Future<Box<dynamic>> Function()? openMeta,
    this.limit = 30,
  }) : _openMeta = openMeta ?? HiveService.getMetaDataBox;

  static const _lastSeenKey = 'announcements_last_seen';

  final FirebaseFirestore _firestore;
  final Future<Box<dynamic>> Function() _openMeta;
  final int limit;

  @override
  Future<List<Announcement>> fetch() async {
    final snapshot = await _firestore
        .collection('announcements')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .get();

    return snapshot.docs
        .map((doc) => announcementFromMap(doc.id, doc.data()))
        .whereType<Announcement>()
        .toList();
  }

  @override
  Future<DateTime?> getLastSeen() async {
    final box = await _openMeta();
    final millis = box.get(_lastSeenKey);

    return millis is int ? DateTime.fromMillisecondsSinceEpoch(millis) : null;
  }

  @override
  Future<void> markSeen(DateTime createdAt) async {
    final box = await _openMeta();
    await box.put(_lastSeenKey, createdAt.millisecondsSinceEpoch);
  }
}

/// Null when the document is missing a field, so one bad announcement never
/// hides the rest.
Announcement? announcementFromMap(String id, Map<String, dynamic> data) {
  final title = data['title'];
  final body = data['body'];
  final createdAt = data['createdAt'];
  if (title is! String || body is! String || createdAt is! Timestamp) {
    return null;
  }

  return Announcement(
    id: id,
    title: title,
    body: body,
    createdAt: createdAt.toDate(),
  );
}
