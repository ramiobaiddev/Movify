import 'package:equatable/equatable.dart';
import 'package:movify/features/reminders/domain/entities/announcement.dart';

enum AnnouncementsStatus { loading, loaded, error }

class AnnouncementsState extends Equatable {
  const AnnouncementsState({
    this.status = AnnouncementsStatus.loading,
    this.items = const [],
    this.lastSeen,
  });

  final AnnouncementsStatus status;

  /// Newest first.
  final List<Announcement> items;
  final DateTime? lastSeen;

  /// How many announcements are newer than the one last seen.
  int get unreadCount {
    final seen = lastSeen;
    if (seen == null) {
      return items.length;
    }

    return items.where((a) => a.createdAt.isAfter(seen)).length;
  }

  bool get hasUnread => unreadCount > 0;

  AnnouncementsState copyWith({
    AnnouncementsStatus? status,
    List<Announcement>? items,
    DateTime? lastSeen,
  }) => AnnouncementsState(
    status: status ?? this.status,
    items: items ?? this.items,
    lastSeen: lastSeen ?? this.lastSeen,
  );

  @override
  List<Object?> get props => [status, items, lastSeen];
}
