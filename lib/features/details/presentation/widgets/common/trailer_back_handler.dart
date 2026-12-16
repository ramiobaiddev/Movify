import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/routing/core/route_pop_guard.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';

/// Gives the trailer first refusal on the system back button and the Android
/// predictive-back gesture: back exits fullscreen, then minimizes the expanded
/// trailer, and only then falls through to the router.
///
/// Observers are notified in registration order, so this must sit *above*
/// `MaterialApp.router` (whose Router registers its own back handling when it
/// mounts). While active, it also blocks the underlying route's pop gesture via
/// [RoutePopGuard] so Android's `PredictiveBackPageTransitionsBuilder` does not
/// pop the page underneath in the same gesture.
class TrailerBackHandler extends StatefulWidget {
  const TrailerBackHandler({super.key, required this.child});

  final Widget child;

  @override
  State<TrailerBackHandler> createState() => _TrailerBackHandlerState();
}

class _TrailerBackHandlerState extends State<TrailerBackHandler>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    RoutePopGuard.instance.setBlocked(blocked: false);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  bool get _canHandleBack {
    final state = context.read<TrailerPlayerCubit>().state;
    return state.isVisible && !state.isMini;
  }

  bool _handleBack() {
    if (!_canHandleBack) {
      return false;
    }
    final cubit = context.read<TrailerPlayerCubit>();
    if (cubit.state.isFullscreen) {
      cubit.exitFullscreen();
    } else {
      cubit.minimize();
    }
    return true;
  }

  @override
  Future<bool> didPopRoute() async => _handleBack();

  // Predictive back (Android 13+, enableOnBackInvokedCallback): claim the
  // gesture so the router does not start popping the page underneath.
  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) => _canHandleBack;

  @override
  void handleCommitBackGesture() => _handleBack();

  @override
  Widget build(BuildContext context) =>
      BlocListener<TrailerPlayerCubit, TrailerPlayerState>(
        listenWhen: (previous, current) =>
            (previous.isVisible && !previous.isMini) !=
            (current.isVisible && !current.isMini),
        listener: (_, state) {
          RoutePopGuard.instance.setBlocked(
            blocked: state.isVisible && !state.isMini,
          );
        },
        child: widget.child,
      );
}
