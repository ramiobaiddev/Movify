import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

class TrailerPlayerCubit extends Cubit<TrailerPlayerState> {
  TrailerPlayerCubit() : super(const TrailerPlayerState());

  void play(VideoItem video) =>
      emit(state.copyWith(video: video, isMini: false));

  void minimize() {
    if (state.isVisible && !state.isMini) {
      emit(state.copyWith(isMini: true));
    }
  }

  void expand() {
    if (state.isVisible && state.isMini) {
      emit(state.copyWith(isMini: false));
    }
  }

  void dockTo(MiniCorner corner) {
    if (state.corner != corner) {
      emit(state.copyWith(corner: corner));
    }
  }

  void dismiss() => emit(const TrailerPlayerState());
}
