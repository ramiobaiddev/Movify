import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';

/// Locks landscape and hides system bars while the trailer is fullscreen, and
/// restores the app's normal orientation and edge-to-edge UI when it exits
/// (including when the trailer is closed or minimized while fullscreen).
class TrailerFullscreenEffects extends StatelessWidget {
  const TrailerFullscreenEffects({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocListener<TrailerPlayerCubit, TrailerPlayerState>(
        listenWhen: (previous, current) =>
            previous.isFullscreen != current.isFullscreen,
        listener: (context, state) {
          if (state.isFullscreen) {
            unawaited(
              SystemChrome.setPreferredOrientations(const [
                DeviceOrientation.landscapeLeft,
                DeviceOrientation.landscapeRight,
              ]),
            );
            unawaited(
              SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
            );
          } else {
            unawaited(
              SystemChrome.setPreferredOrientations(const [
                DeviceOrientation.portraitUp,
                DeviceOrientation.landscapeLeft,
                DeviceOrientation.landscapeRight,
              ]),
            );
            unawaited(
              SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge),
            );
          }
        },
        child: child,
      );
}
