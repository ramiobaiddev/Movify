import 'package:equatable/equatable.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

enum MiniCorner { topLeft, topRight, bottomLeft, bottomRight }

class TrailerPlayerState extends Equatable {
  const TrailerPlayerState({
    this.video,
    this.isMini = false,
    this.isFullscreen = false,
    this.corner = MiniCorner.bottomRight,
  });

  final VideoItem? video;
  final bool isMini;
  final bool isFullscreen;
  final MiniCorner corner;

  bool get isVisible => video != null;

  TrailerPlayerState copyWith({
    VideoItem? video,
    bool? isMini,
    bool? isFullscreen,
    MiniCorner? corner,
  }) => TrailerPlayerState(
    video: video ?? this.video,
    isMini: isMini ?? this.isMini,
    isFullscreen: isFullscreen ?? this.isFullscreen,
    corner: corner ?? this.corner,
  );

  @override
  List<Object?> get props => [video, isMini, isFullscreen, corner];
}
