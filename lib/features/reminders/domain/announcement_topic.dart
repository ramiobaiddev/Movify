/// The push topic behind the Announcements switch.
abstract interface class AnnouncementTopic {
  Future<void> setSubscribed({required bool subscribed});
}
