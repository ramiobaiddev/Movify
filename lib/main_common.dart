import 'dart:async';

import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/config/env/app_config.dart';
import 'package:movify/core/analytics/force_update_tracker.dart';
import 'package:movify/core/bootstrap/app_bootstrap.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/notification/notification_service.dart';
import 'package:movify/core/observer/bloc_observer.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/main_widgets/main_multi_providers.dart';

Future<void> bootApp(AppConfig config) async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: binding);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  getIt.registerSingleton<AppConfig>(config);
  await initLocalStorage();
  await initFirebase(config);

  Bloc.observer = SimpleBlocObserver();
  await setupDependencies();

  await Future.wait([
    RemoteConfigService.instance.init(),
    NotificationService.instance.init(),
  ]);
  unawaited(
    ForceUpdateTracker.checkAndLogCompleted(
      currentVersion: RemoteConfigService.instance.currentAppVersion,
      isUpdateRequired: RemoteConfigService.instance.isUpdateRequired,
    ),
  );
  unawaited(recordShorebirdPatch());

  FlutterNativeSplash.remove();

  runApp(
    kDebugMode
        ? DevicePreview(builder: (context) => const MyApp())
        : const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MainMultiProviders();
}
