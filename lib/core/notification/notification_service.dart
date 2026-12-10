import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/notification/fcm_token_manger.dart';
import 'package:movify/core/utils/app_logger.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/session_state.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/presentation/core/reminder_tap_handler.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();
  late FcmTokenManager _tokenManager;
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();

  /// The shared plugin instance, for features that schedule their own
  /// notifications (reminders).
  FlutterLocalNotificationsPlugin get local => _local;

  /// Stands in for a pushed announcement that launched the app, which has no
  /// payload of its own.
  static const announcementPayload = 'announcement';

  String? _pendingLaunchPayload;

  /// Whether a notification payload that launched the app from a terminated
  /// state is still waiting to be handled.
  bool get hasPendingLaunchPayload => _pendingLaunchPayload != null;

  /// Returns and clears the notification payload that launched the app from a
  /// terminated state, if any.
  String? consumeLaunchPayload() {
    final payload = _pendingLaunchPayload;
    _pendingLaunchPayload = null;

    return payload;
  }

  // Counter to generate unique notification IDs
  int _notificationId = 0;

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Used for important notifications.',
    importance: Importance.max,
  );

  Future<void> init() async {
    try {
      // 1) permissions (Removed: We now handle this via the Profile Settings switch)
      // We no longer ask immediately on app launch to improve UX.

      // 2) local notification init
      await _initLocalNotifications();

      // 3) configure FCM handlers
      await _initFCMListeners();
      _tokenManager = FcmTokenManager(
        messaging: FirebaseMessaging.instance,
        firestore: FirebaseFirestore.instance,
        uidProvider: () {
          final sessionCubit = getIt<SessionCubit>();
          final state = sessionCubit.state;

          if (state is SessionAuthenticated) {
            return state.user.uid;
          }
          return null;
        },
        resubscribeTopics: () async {
          // later: genres list from Hive
        },
      );

      // Sync FCM token in the background so offline launches don't block splash.
      unawaited(_tokenManager.init());
    } on Object catch (e) {
      AppLogger.log('NotificationService.init failed: $e');
    }
  }

  Future<void> _initLocalNotifications() async {
    // Android settings
    const android = AndroidInitializationSettings(
      '@drawable/ic_launcher_monochrome',
    );

    // iOS settings
    const ios = DarwinInitializationSettings();

    const initSettings = InitializationSettings(android: android, iOS: ios);

    await _local.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (resp) {
        final payload = resp.payload;
        if (ReminderPayload.isReminder(payload)) {
          handleReminderTap(payload);
        } else {
          openNotificationsInbox();
        }
      },
    );

    final launchDetails = await _local.getNotificationAppLaunchDetails();
    if (launchDetails?.didNotificationLaunchApp ?? false) {
      _pendingLaunchPayload = launchDetails?.notificationResponse?.payload;
    }

    // Create Android notification channel
    await _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);
  }

  Future<void> _initFCMListeners() async {
    // Foreground: show local notification manually
    FirebaseMessaging.onMessage.listen((message) {
      _showForegroundNotification(message);
    });

    // Tapped when app was in background
    FirebaseMessaging.onMessageOpenedApp.listen((_) {
      openNotificationsInbox();
    });

    // Tapped when app was terminated
    final initialMessage = await _fcm.getInitialMessage();
    if (initialMessage != null) {
      _pendingLaunchPayload ??= announcementPayload;
    }
  }

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) {
      return;
    }

    final dataPayload = jsonEncode(message.data);

    // Android details
    final androidDetails = AndroidNotificationDetails(
      _channel.id,
      _channel.name,
      channelDescription: _channel.description,
      importance: Importance.max,
      priority: Priority.high,
      icon: '@drawable/ic_launcher_monochrome',
    );

    // iOS details
    const iosDetails = DarwinNotificationDetails(sound: 'default');

    // Use unique ID for each notification
    final id = _notificationId++;

    await _local.show(
      id: id,
      title: notification.title,
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      ),
      payload: dataPayload,
    );
  }

  Future<void> onUserAuthenticated() async {
    await _tokenManager.syncToken();
    // await _resubscribeTopics(); // (genres later)
  }

  Future<void> onUserLoggedOutOrGuest() async {
    await _tokenManager.logoutCleanup();
  }
}
