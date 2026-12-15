import 'package:equatable/equatable.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

enum MiniCorner { topLeft, topRight, bottomLeft, bottomRight }

enum TrailerMode { expanded, mini, fullScreen }

class TrailerPlayerState extends Equatable {
  const TrailerPlayerState({
    this.video,
    this.mode = TrailerMode.expanded,
    this.corner = MiniCorner.bottomRight,
  });

  final VideoItem? video;
  final TrailerMode mode;
  final MiniCorner corner;

  bool get isVisible => video != null;
  bool get isMini => mode == TrailerMode.mini;
  bool get isFullScreen => mode == TrailerMode.fullScreen;

  TrailerPlayerState copyWith({
    VideoItem? video,
    TrailerMode? mode,
    MiniCorner? corner,
  }) => TrailerPlayerState(
    video: video ?? this.video,
    mode: mode ?? this.mode,
    corner: corner ?? this.corner,
  );

  @override
  List<Object?> get props => [video, mode, corner];
}
