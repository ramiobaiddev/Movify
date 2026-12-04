import 'package:movify/core/analytics/app_analytics.dart';

/// Keeps every event as a short string, e.g. `login:google`, so a test can
/// compare the whole list.
class RecordingAnalytics implements AppAnalytics {
  final List<String> events = [];

  @override
  Future<void> logContentViewed({
    required int contentId,
    required String contentType,
  }) async => events.add('content_viewed:$contentType:$contentId');

  @override
  Future<void> logSearch({required String term, required String tab}) async =>
      events.add('search:$term:$tab');

  @override
  Future<void> logFavoriteToggled({
    required int contentId,
    required String contentType,
    required bool isFavorite,
  }) async => events.add('favorite:$contentType:$contentId:$isFavorite');

  @override
  Future<void> logAdInteraction({
    required String adUnitId,
    required String format,
    required String action,
  }) async => events.add('ad:$format:$action');

  @override
  Future<void> logLogin({required String method}) async =>
      events.add('login:$method');

  @override
  Future<void> logReminderSet({
    required String contentType,
    required bool isEpisode,
  }) async => events.add('reminder_set:$contentType:$isEpisode');

  @override
  Future<void> logNotificationPromptResult({
    required String result,
    required bool forced,
  }) async => events.add('prompt:$result:$forced');

  @override
  Future<void> logShare({
    required String contentType,
    required String itemId,
  }) async => events.add('share:$contentType:$itemId');
}
