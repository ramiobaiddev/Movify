import 'package:firebase_analytics/firebase_analytics.dart';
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

/// Initializes Firebase Core, App Check, Crashlytics, Analytics, and background messaging.
Future<void> initFirebase(AppConfig config) async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(options: config.firebaseOptions);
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

  await Future.wait([
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(!kDebugMode),
    FirebaseCrashlytics.instance.setCustomKey('env', config.environmentName),
    FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(!kDebugMode),
  ]);

  FlutterError.onError = (details) {
    if (_isTransientNetworkError(details.exception)) {
      FirebaseCrashlytics.instance.recordFlutterError(details);
    } else {
      FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    }
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(
      error,
      stack,
      fatal: !_isTransientNetworkError(error),
    );
    return true;
  };

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
}

bool _isTransientNetworkError(Object error) {
  final text = error.toString();
  return text.contains('SocketException') ||
      text.contains('ClientException') ||
      text.contains('HandshakeException') ||
      text.contains('HttpException');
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
