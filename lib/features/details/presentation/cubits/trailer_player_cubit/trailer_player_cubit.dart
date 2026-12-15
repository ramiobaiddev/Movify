import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

class TrailerPlayerCubit extends Cubit<TrailerPlayerState> {
  TrailerPlayerCubit() : super(const TrailerPlayerState());

  void play(VideoItem video) =>
      emit(state.copyWith(video: video, mode: TrailerMode.expanded));

  void minimize() {
    if (state.isVisible && !state.isMini) {
      emit(state.copyWith(mode: TrailerMode.mini));
    }
  }

  void expand() {
    if (state.isVisible && state.isMini) {
      emit(state.copyWith(mode: TrailerMode.expanded));
    }
  }

  void enterFullScreen() {
    if (state.isVisible && !state.isFullScreen) {
      emit(state.copyWith(mode: TrailerMode.fullScreen));
    }
  }

  void exitFullScreen() {
    if (state.isVisible && state.isFullScreen) {
      emit(state.copyWith(mode: TrailerMode.expanded));
    }
  }

  void toggleFullScreen() =>
      state.isFullScreen ? exitFullScreen() : enterFullScreen();

  void dockTo(MiniCorner corner) {
    if (state.corner != corner) {
      emit(state.copyWith(corner: corner));
    }
  }

  void dismiss() => emit(const TrailerPlayerState());
}
