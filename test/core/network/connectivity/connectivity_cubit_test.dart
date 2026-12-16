import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movify/core/network/connectivity/connectivity_cubit.dart';

class MockConnectivity extends Mock implements Connectivity {}

class MockInternetConnection extends Mock implements InternetConnection {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockConnectivity mockConnectivity;
  late MockInternetConnection mockInternetConnection;

  late StreamController<List<ConnectivityResult>> connectivityStreamController;
  late StreamController<InternetStatus> internetStreamController;

  const testDebounce = Duration(milliseconds: 100);

  setUp(() {
    mockConnectivity = MockConnectivity();
    mockInternetConnection = MockInternetConnection();

    connectivityStreamController =
        StreamController<List<ConnectivityResult>>.broadcast();
    internetStreamController = StreamController<InternetStatus>.broadcast();

    when(
      () => mockConnectivity.onConnectivityChanged,
    ).thenAnswer((_) => connectivityStreamController.stream);

    when(
      () => mockInternetConnection.onStatusChange,
    ).thenAnswer((_) => internetStreamController.stream);
  });

  tearDown(() async {
    await connectivityStreamController.close();
    await internetStreamController.close();
  });

  group('ConnectivityCubit', () {
    blocTest<ConnectivityCubit, NetworkStatus>(
      'emits [connected] on initialization when internet is available',
      build: () {
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => true);

        return ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: testDebounce,
        );
      },
      expect: () => [NetworkStatus.connected],
    );

    blocTest<ConnectivityCubit, NetworkStatus>(
      'emits [disconnected] immediately on cold start with dead Wi-Fi',
      build: () {
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => false);

        return ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: const Duration(seconds: 5),
        );
      },
      expect: () => [NetworkStatus.disconnected],
    );

    blocTest<ConnectivityCubit, NetworkStatus>(
      'emits [disconnected] after debounce when connectivity stream emits [none]',
      build: () {
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => true);

        return ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: testDebounce,
        );
      },
      act: (cubit) async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        connectivityStreamController.add([ConnectivityResult.none]);
      },
      wait: const Duration(milliseconds: 200),
      skip: 1,
      expect: () => [NetworkStatus.disconnected],
    );

    blocTest<ConnectivityCubit, NetworkStatus>(
      'emits [connected] immediately when internet stream emits connected',
      build: () {
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.none]);
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => false);

        return ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: testDebounce,
        );
      },
      act: (cubit) async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        internetStreamController.add(InternetStatus.connected);
      },
      wait: const Duration(milliseconds: 50),
      skip: 1,
      expect: () => [NetworkStatus.connected],
    );

    blocTest<ConnectivityCubit, NetworkStatus>(
      'drops stale probe result when newer interface succeeds first',
      build: () {
        final slowDeadWifi = Completer<bool>();
        var callCount = 0;

        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(() => mockInternetConnection.hasInternetAccess).thenAnswer((_) {
          callCount++;
          if (callCount == 1) {
            return slowDeadWifi.future;
          }
          // Complete the older dead-Wi-Fi probe after the newer mobile probe.
          Future<void>.delayed(const Duration(milliseconds: 30), () {
            if (!slowDeadWifi.isCompleted) {
              slowDeadWifi.complete(false);
            }
          });
          return Future<bool>.value(true);
        });

        return ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: testDebounce,
        );
      },
      act: (cubit) async {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        connectivityStreamController.add([ConnectivityResult.mobile]);
      },
      wait: const Duration(milliseconds: 200),
      expect: () => [NetworkStatus.connected],
    );

    blocTest<ConnectivityCubit, NetworkStatus>(
      'does not flash checking when switching from dead Wi-Fi to dead mobile data',
      build: () {
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => false);

        return ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: testDebounce,
        );
      },
      act: (cubit) async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        connectivityStreamController.add([ConnectivityResult.mobile]);
      },
      wait: const Duration(milliseconds: 100),
      expect: () => [NetworkStatus.disconnected],
    );

    blocTest<ConnectivityCubit, NetworkStatus>(
      're-verifies silently on resume without flashing checking',
      build: () {
        var online = false;
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => online);

        final cubit = ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: testDebounce,
        );

        Future<void>.delayed(const Duration(milliseconds: 40), () {
          online = true;
        });

        return cubit;
      },
      act: (cubit) async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        cubit.didChangeAppLifecycleState(AppLifecycleState.paused);
        await Future<void>.delayed(const Duration(milliseconds: 40));
        cubit.didChangeAppLifecycleState(AppLifecycleState.resumed);
      },
      wait: const Duration(milliseconds: 100),
      expect: () => [NetworkStatus.disconnected, NetworkStatus.connected],
    );

    test(
      'NetworkInfo interface getters reflect current state correctly',
      () async {
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => true);

        final cubit = ConnectivityCubit(
          connectivity: mockConnectivity,
          internetChecker: mockInternetConnection,
          offlineDebounce: testDebounce,
        );

        // Initially checking -> not yet confirmed connected
        expect(cubit.isConnected, false);
        expect(cubit.isChecking, true);

        // Wait for async init
        await Future<void>.delayed(const Duration(milliseconds: 50));

        // Should be connected
        expect(cubit.isConnected, true);
        expect(cubit.isOnline, true);
        expect(cubit.isChecking, false);
        expect(cubit.isOffline, false);

        await cubit.close();
      },
    );
  });
}
