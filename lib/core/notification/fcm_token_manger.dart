// ignore_for_file: empty_catches

import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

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
  String? _currentRegistrationId;
  StreamSubscription<String>? _registeredSubscription;

  // ---------------------------
  // Public API
  // ---------------------------

  /// Call once on app startup
  Future<void> init() async {
    if (_initialized) {
      return;
    }
    _initialized = true;

    _registeredSubscription = messaging.onRegistered.listen((fid) async {
      _currentRegistrationId = fid;
      await _saveTokenToFirestore(fid);

      // Important: re-registration can lose topic subscriptions in edge cases,
      // re-subscribe to ensure reliability.
      await resubscribeTopics();
    });

    await syncToken();
  }

  /// Call on startup and after login to ensure registration ID is saved to current user
  Future<void> syncToken() async {
    try {
      if (_currentRegistrationId != null) {
        await _saveTokenToFirestore(_currentRegistrationId!);
      }
      await messaging.register();
    } catch (e) {}
  }

  /// Call on logout if you want to detach registration ID from the user
  Future<void> logoutCleanup() async {
    try {
      final uid = uidProvider();
      final registrationId = _currentRegistrationId;
      if (uid != null && registrationId != null) {
        final doc = firestore
            .collection('users')
            .doc(uid)
            .collection('fcm_tokens')
            .doc(registrationId);

        await doc.delete();
      }

      if (deleteTokenOnLogout) {
        await messaging.unregister();
        _currentRegistrationId = null;
      }
    } catch (e) {}
  }

  Future<void> dispose() async {
    await _registeredSubscription?.cancel();
    _registeredSubscription = null;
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
    } catch (e) {}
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
    } catch (e) {}
  }
}
