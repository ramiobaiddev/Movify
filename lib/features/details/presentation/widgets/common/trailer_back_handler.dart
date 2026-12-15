import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';

/// Gives the trailer first refusal on the system back button and the Android
/// predictive-back gesture: back exits fullscreen, then minimizes the expanded
/// trailer, and only then falls through to the router.
///
/// Observers are notified in registration order, so this must sit *above*
/// `MaterialApp.router` (whose Router registers its own back handling when it
/// mounts). The overlay itself is a sibling of the Router and registers too
/// late to win, which is why back used to pop the details screen instead.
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
  Widget build(BuildContext context) => widget.child;
}
