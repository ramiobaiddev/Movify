import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:movify/config/env/app_config.dart';
import 'package:movify/core/storage/hive/hive_adapters_registers.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }
}

/// Initializes locale formatting, Hive boxes/adapters, and HydratedBloc storage.
Future<void> initLocalStorage() async {
  await Future.wait([initializeDateFormatting(), Hive.initFlutter()]);
  hiveAdapterRegisters();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
}

/// Initializes Firebase Core, App Check, Crashlytics, and background messaging.
Future<void> initFirebase(AppConfig config) async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: config.firebaseOptions,
      name: config.environmentName,
    );
  }
  try {
    await FirebaseAppCheck.instance.activate(
      providerAndroid: kDebugMode
          ? const AndroidDebugProvider()
          : const AndroidPlayIntegrityProvider(),
    );
  } on Object {
    // Non-fatal: continue booting if App Check provider fails to register.
  }

  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
    !kDebugMode,
  );
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
}

/// Records the active Shorebird patch number to Crashlytics in the background.
Future<void> recordShorebirdPatch() async {
  try {
    final patch = await ShorebirdUpdater().readCurrentPatch();
    await FirebaseCrashlytics.instance.setCustomKey(
      'shorebird_patch_number',
      '${patch?.number}',
    );
  } on Object {
    // Non-fatal: continue silently if patch lookup is unavailable.
  }
}
