import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

/// Opens [video] in the app-wide [TrailerOverlay] so users can minimize it
/// into an in-app floating mini-player while browsing.
Future<void> showTrailerPlayer(BuildContext context, VideoItem video) async {
  context.read<TrailerPlayerCubit>().play(video);
}
