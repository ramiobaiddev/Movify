import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:movify/core/utils/app_logger.dart';

typedef UidProvider = String? Function();

class FcmTokenManager {
  FcmTokenManager({
    this.deleteTokenOnLogout = true,
    required this.messaging,
    required this.firestore,
    required this.uidProvider,
    required this.resubscribeTopics,
  }) : super();

  final FirebaseMessaging messaging;
  final FirebaseFirestore firestore;
  final UidProvider uidProvider;
  final Future<void> Function() resubscribeTopics;

  /// If true, unregistering on logout prevents pushes reaching this device
  /// until next login registers a new installation ID.
  final bool deleteTokenOnLogout;

  bool _initialized = false;
  StreamSubscription<String>? _tokenRefreshSubscription;

  // ---------------------------
  // Public API
  // ---------------------------

  /// Call once on app startup
  Future<void> init() async {
    if (_initialized) {
      return;
    }
    _initialized = true;

    // ignore: deprecated_member_use
    _tokenRefreshSubscription = messaging.onTokenRefresh.listen((
      newToken,
    ) async {
      await _saveTokenToFirestore(newToken);

      // Important: token refresh can lose topic subscriptions in edge cases,
      // re-subscribe to ensure reliability.
      await resubscribeTopics();
    });

    await syncToken();
  }

  /// Call on startup and after login to ensure FCM token is saved to current user
  Future<void> syncToken() async {
    try {
      // ignore: deprecated_member_use
      final token = await messaging.getToken();
      if (token == null) {
        return;
      }
      await _saveTokenToFirestore(token);
    } on Object catch (e) {
      AppLogger.log('FcmTokenManager.syncToken failed: $e');
    }
  }

  /// Call on logout if you want to detach FCM token from the user
  Future<void> logoutCleanup() async {
    try {
      final uid = uidProvider();
      // ignore: deprecated_member_use
      final token = await messaging.getToken();
      if (uid != null && token != null) {
        final doc = firestore
            .collection('users')
            .doc(uid)
            .collection('fcm_tokens')
            .doc(token);

        await doc.delete();
      }

      if (deleteTokenOnLogout) {
        // ignore: deprecated_member_use
        await messaging.deleteToken();
      }
    } on Object catch (e) {
      AppLogger.log('FcmTokenManager.logoutCleanup failed: $e');
    }
  }

  Future<void> dispose() async {
    await _tokenRefreshSubscription?.cancel();
    _tokenRefreshSubscription = null;
  }

  /// Optional: run on login/startup occasionally to clean stale tokens
  Future<void> cleanupStaleTokens({int days = 30}) async {
    try {
      final uid = uidProvider();
      if (uid == null) {
        return;
      }

      final cutoffDate = DateTime.now().subtract(Duration(days: days));
      final cutoffTimestamp = Timestamp.fromDate(cutoffDate);

      final col = firestore
          .collection('users')
          .doc(uid)
          .collection('fcm_tokens');

      final snapshot = await col
          .where('lastSeenAt', isLessThan: cutoffTimestamp)
          .get();

      if (snapshot.docs.isEmpty) {
        return;
      }

      final batch = firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
    } on Object catch (e) {
      AppLogger.log('FcmTokenManager.cleanupStaleTokens failed: $e');
    }
  }

  // ---------------------------
  // Internals
  // ---------------------------

  Future<void> _saveTokenToFirestore(String token) async {
    try {
      final uid = uidProvider();
      if (uid == null) {
        return;
      }

      final doc = firestore
          .collection('users')
          .doc(uid)
          .collection('fcm_tokens')
          .doc(token);

      await doc.set({
        "token": token,
        "platform": Platform.isAndroid ? "android" : "ios",
        "lastSeenAt": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on Object catch (e) {
      AppLogger.log('FcmTokenManager._saveTokenToFirestore failed: $e');
    }
  }
}
