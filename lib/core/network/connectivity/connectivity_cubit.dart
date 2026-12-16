import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:movify/core/network/connectivity/network_info.dart';

/// Connectivity status exposed to the rest of the app.
enum NetworkStatus { connected, disconnected, checking }

/// Monitors device connectivity using both [Connectivity] (system
/// level) and [InternetConnection] (actual reachability check).
///
/// Also implements [NetworkInfo] so the data layer can depend on a
/// simple `bool get isConnected` without knowing about Cubit/Bloc.
class ConnectivityCubit extends Cubit<NetworkStatus>
    with WidgetsBindingObserver
    implements NetworkInfo {
  final Connectivity _connectivity;
  final InternetConnection _internetChecker;
  final bool _ownsInternetChecker;
  final Duration _offlineDebounce;

  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  StreamSubscription<InternetStatus>? _internetSub;
  Timer? _offlineDebounceTimer;

  bool _isForeground = true;
  int _probeGeneration = 0;
  DateTime _lastStatusChange = DateTime.now();

  ConnectivityCubit({
    Connectivity? connectivity,
    InternetConnection? internetChecker,
    Duration offlineDebounce = const Duration(seconds: 2),
  }) : _connectivity = connectivity ?? Connectivity(),
       _ownsInternetChecker = internetChecker == null,
       _offlineDebounce = offlineDebounce,
       _internetChecker =
           internetChecker ??
           InternetConnection.createInstance(
             checkInterval: const Duration(seconds: 5),
             useDefaultOptions: false,
             customCheckOptions: [
               InternetCheckOption(
                 uri: Uri.parse('https://one.one.one.one'),
                 timeout: const Duration(seconds: 2),
               ),
               InternetCheckOption(
                 uri: Uri.parse('https://clients3.google.com/generate_204'),
                 timeout: const Duration(seconds: 2),
                 responseStatusFn: (response) => response.statusCode == 204,
               ),
               InternetCheckOption(
                 uri: Uri.parse(
                   'https://captive.apple.com/hotspot-detect.html',
                 ),
                 timeout: const Duration(seconds: 2),
               ),
             ],
           ),
       super(NetworkStatus.checking) {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _isForeground = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    WidgetsBinding.instance.addObserver(this);
    unawaited(_initialize());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final wasForeground = _isForeground;
    _isForeground = state == AppLifecycleState.resumed;

    if (_isForeground && !wasForeground) {
      _offlineDebounceTimer?.cancel();
      _offlineDebounceTimer = null;
      _internetSub?.resume();
      // Re-verify silently without flashing checking/offline on resume.
      unawaited(_verifyConnectivity(emitChecking: false));
    } else if (!_isForeground && wasForeground) {
      _offlineDebounceTimer?.cancel();
      _offlineDebounceTimer = null;
      _internetSub?.pause();
    }
  }

  // ── Initialization ──────────────────────────────────────────────────

  Future<void> _initialize() async {
    _connectivitySub = _connectivity.onConnectivityChanged.listen(
      _onConnectivityChanged,
      onError: (_) => _updateStatus(false),
    );

    // Run a single initial probe before starting periodic polling so cold
    // start does not fire duplicate parallel HTTP checks.
    await _verifyConnectivity(emitChecking: false);
    if (isClosed) {
      return;
    }

    _internetSub = _internetChecker.onStatusChange.listen(
      _onInternetStatusChanged,
      onError: (_) => _updateStatus(false),
    );

    if (!_isForeground) {
      _internetSub?.pause();
    }
  }

  Future<void> _verifyConnectivity({required bool emitChecking}) async {
    final generation = ++_probeGeneration;
    if (emitChecking && !isClosed) {
      emit(NetworkStatus.checking);
    }

    try {
      final results = await _connectivity.checkConnectivity();
      if (isClosed || generation != _probeGeneration) {
        return;
      }
      await _evaluateConnectivity(results, generation: generation);
    } catch (_) {
      if (isClosed || generation != _probeGeneration) {
        return;
      }
      _updateStatus(false);
    }
  }

  // ── Event handlers ──────────────────────────────────────────────────

  Future<void> _onConnectivityChanged(List<ConnectivityResult> results) async {
    final generation = ++_probeGeneration;
    await _evaluateConnectivity(results, generation: generation);
  }

  Future<void> _evaluateConnectivity(
    List<ConnectivityResult> results, {
    required int generation,
  }) async {
    final hasInterface =
        results.isNotEmpty && results.any((r) => r != ConnectivityResult.none);

    if (!hasInterface) {
      _updateStatus(false);
      return;
    }

    try {
      final hasInternet = await _internetChecker.hasInternetAccess;
      if (isClosed || generation != _probeGeneration) {
        return;
      }
      _updateStatus(hasInternet);
    } catch (_) {
      if (isClosed || generation != _probeGeneration) {
        return;
      }
      _updateStatus(false);
    }
  }

  void _onInternetStatusChanged(InternetStatus status) {
    // Advance generation so any older in-flight connectivity probe cannot
    // overwrite this newer reachability result.
    ++_probeGeneration;
    _updateStatus(status == InternetStatus.connected);
  }

  // ── Status management ───────────────────────────────────────────────

  void _updateStatus(bool hasConnection) {
    if (isClosed) {
      return;
    }

    // Ignore background probe failures caused by OS background restrictions.
    if (!hasConnection && !_isForeground) {
      return;
    }

    if (hasConnection) {
      _offlineDebounceTimer?.cancel();
      _offlineDebounceTimer = null;
      if (state != NetworkStatus.connected) {
        _lastStatusChange = DateTime.now();
        emit(NetworkStatus.connected);
      }
      return;
    }

    // Cold start or explicit checkStatus(): emit disconnected immediately
    // without waiting for the handoff debounce.
    if (state == NetworkStatus.checking) {
      _offlineDebounceTimer?.cancel();
      _offlineDebounceTimer = null;
      _lastStatusChange = DateTime.now();
      emit(NetworkStatus.disconnected);
      return;
    }

    if (state == NetworkStatus.disconnected) {
      return;
    }

    // Debounce disconnection while connected to prevent false offline flashes
    // during brief network handoffs (e.g. Wi-Fi <-> cellular).
    if (_offlineDebounceTimer?.isActive ?? false) {
      return;
    }
    _offlineDebounceTimer = Timer(_offlineDebounce, () {
      _offlineDebounceTimer = null;
      if (!isClosed && _isForeground && state == NetworkStatus.connected) {
        _lastStatusChange = DateTime.now();
        emit(NetworkStatus.disconnected);
      }
    });
  }

  // ── Public API ──────────────────────────────────────────────────────

  /// [NetworkInfo] implementation — used by the data layer.
  ///
  /// Returns `true` only when connectivity is confirmed so cold-start
  /// requests on dead Wi-Fi/data serve Hive cache immediately instead of
  /// hanging on network timeouts.
  @override
  bool get isConnected => state == NetworkStatus.connected;

  bool get isOnline => state == NetworkStatus.connected;
  bool get isOffline => state == NetworkStatus.disconnected;
  bool get isChecking => state == NetworkStatus.checking;

  DateTime get lastStatusChange => _lastStatusChange;

  /// Force a re-check of connectivity status.
  Future<void> checkStatus() => _verifyConnectivity(emitChecking: true);

  // ── Lifecycle ───────────────────────────────────────────────────────

  @override
  Future<void> close() {
    WidgetsBinding.instance.removeObserver(this);
    _connectivitySub?.cancel();
    _internetSub?.cancel();
    _offlineDebounceTimer?.cancel();
    if (_ownsInternetChecker) {
      unawaited(_internetChecker.dispose());
    }
    return super.close();
  }
}
