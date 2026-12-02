import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/features/reminders/domain/repo/announcement_repo.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_state.dart';

/// App-wide announcements, so the Home bell can show an unread dot.
class AnnouncementsCubit extends Cubit<AnnouncementsState> {
  AnnouncementsCubit(this._repo) : super(const AnnouncementsState());

  final AnnouncementRepo _repo;

  Future<void> load() async {
    emit(state.copyWith(status: AnnouncementsStatus.loading));
    try {
      final items = await _repo.fetch();
      final lastSeen = await _repo.getLastSeen();
      if (!isClosed) {
        emit(
          AnnouncementsState(
            status: AnnouncementsStatus.loaded,
            items: items,
            lastSeen: lastSeen,
          ),
        );
      }
    } on Object catch (e, st) {
      debugPrint('Announcements load failed: $e\n$st');
      if (!isClosed) {
        emit(state.copyWith(status: AnnouncementsStatus.error));
      }
    }
  }

  /// Called when the user is looking at the list: clears the unread dot.
  Future<void> markSeen() async {
    if (!state.hasUnread) {
      return;
    }
    final newest = state.items.first.createdAt;
    await _repo.markSeen(newest);
    if (!isClosed) {
      emit(state.copyWith(lastSeen: newest));
    }
  }
}
