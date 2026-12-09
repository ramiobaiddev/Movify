import 'package:movify/features/reminders/domain/entities/announcement.dart';

abstract interface class AnnouncementRepo {
  /// Newest first.
  Future<List<Announcement>> fetch();

  /// Creation time of the newest announcement the user has seen, if any.
  Future<DateTime?> getLastSeen();

  Future<void> markSeen(DateTime createdAt);
}
