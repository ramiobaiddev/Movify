import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';
import 'package:movify/features/recently_viewed/domain/repo/viewing_history_repo.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_state.dart';

/// App-wide list of recently opened titles, shared by Home and Profile.
class ViewingHistoryCubit extends Cubit<ViewingHistoryState> {
  ViewingHistoryCubit(this._repo) : super(const ViewingHistoryState());

  final ViewingHistoryRepo _repo;

  Future<void> load() async {
    final items = await _repo.getAll();
    if (!isClosed) {
      emit(ViewingHistoryState(items: items));
    }
  }

  Future<void> record(ViewedTitle title) async {
    await _repo.record(title);
    await load();
  }

  /// True when the history was cleared.
  Future<bool> clear() async {
    try {
      await _repo.clear();
    } on Object {
      return false;
    }
    await load();

    return true;
  }
}
