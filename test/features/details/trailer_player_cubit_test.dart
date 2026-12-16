import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_progress_bar.dart';

void main() {
  const trailer = VideoItem(youtubeKey: 'abc123', name: 'Official Trailer');

  group('TrailerPlayerCubit', () {
    test('starts hidden with default bottom-right corner', () {
      final cubit = TrailerPlayerCubit();
      addTearDown(cubit.close);

      expect(cubit.state.isVisible, isFalse);
      expect(cubit.state.isMini, isFalse);
      expect(cubit.state.isFullscreen, isFalse);
      expect(cubit.state.corner, MiniCorner.bottomRight);
    });

    blocTest<TrailerPlayerCubit, TrailerPlayerState>(
      'play -> minimize -> expand -> toggleFullscreen -> dismiss',
      build: TrailerPlayerCubit.new,
      act: (cubit) {
        cubit
          ..play(trailer)
          ..minimize()
          ..enterFullscreen() // ignored while minimized
          ..expand()
          ..toggleFullscreen()
          ..toggleFullscreen()
          ..dismiss();
      },
      expect: () => const [
        TrailerPlayerState(video: trailer),
        TrailerPlayerState(video: trailer, isMini: true),
        TrailerPlayerState(video: trailer),
        TrailerPlayerState(video: trailer, isFullscreen: true),
        TrailerPlayerState(video: trailer),
        TrailerPlayerState(),
      ],
    );

    blocTest<TrailerPlayerCubit, TrailerPlayerState>(
      'dockTo updates corner and ignores duplicate corner',
      build: TrailerPlayerCubit.new,
      act: (cubit) {
        cubit
          ..dockTo(MiniCorner.topLeft)
          ..dockTo(MiniCorner.topLeft);
      },
      expect: () => const [
        TrailerPlayerState(corner: MiniCorner.topLeft),
      ],
    );
  });

  group('TrailerTimeFormat', () {
    test('formats valid, negative, and non-finite durations', () {
      expect(TrailerTimeFormat.format(0), '0:00');
      expect(TrailerTimeFormat.format(-10), '0:00');
      expect(TrailerTimeFormat.format(double.nan), '0:00');
      expect(TrailerTimeFormat.format(double.infinity), '0:00');
      expect(TrailerTimeFormat.format(59), '0:59');
      expect(TrailerTimeFormat.format(60), '1:00');
      expect(TrailerTimeFormat.format(125.9), '2:05');
    });
  });
}
