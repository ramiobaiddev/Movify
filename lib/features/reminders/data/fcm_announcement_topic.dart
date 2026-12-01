import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';

/// Announcements are sent by the team to the `announcements` FCM topic.
class FcmAnnouncementTopic implements AnnouncementTopic {
  FcmAnnouncementTopic(this._messaging);

  static const topic = 'announcements';

  final FirebaseMessaging _messaging;

  @override
  Future<void> setSubscribed({required bool subscribed}) => subscribed
      ? _messaging.subscribeToTopic(topic)
      : _messaging.unsubscribeFromTopic(topic);
}
