import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:movify/core/analytics/app_analytics.dart';

class FirebaseAnalyticsService implements AppAnalytics {
  static final FirebaseAnalyticsService instance = FirebaseAnalyticsService._();
  FirebaseAnalyticsService._();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  /// Firebase rejects parameter values longer than 100 characters.
  static const int _maxValueLength = 100;

  FirebaseAnalytics get analytics => _analytics;

  Future<void> setUserId(String? id) async {
    try {
      await _analytics.setUserId(id: id);
    } on Object catch (error) {
      debugPrint('Analytics setUserId failed: $error');
    }
  }

  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
    } on Object catch (error) {
      debugPrint('Analytics setUserProperty "$name" failed: $error');
    }
  }

  /// Analytics must never break a screen, so a failed log is dropped.
  Future<void> _log(String name, Map<String, Object> parameters) async {
    try {
      await _analytics.logEvent(name: name, parameters: parameters);
    } on Object catch (error) {
      debugPrint('Analytics "$name" failed: $error');
    }
  }

  /// First launch is over; [method] is `guest` or `google`.
  @override
  Future<void> logOnboardingComplete({required String method}) =>
      _log('onboarding_complete', {'method': method});

  @override
  Future<void> logContentViewed({
    required int contentId,
    required String contentType,
    String? source,
  }) => _log('content_viewed', {
    'content_id': contentId,
    'content_type': contentType,
    'source': ?source,
  });

  @override
  Future<void> logSearch({required String term, required String tab}) =>
      _log('search', {
        'search_term': term.length > _maxValueLength
            ? term.substring(0, _maxValueLength)
            : term,
        'tab': tab,
      });

  @override
  Future<void> logFavoriteToggled({
    required int contentId,
    required String contentType,
    required bool isFavorite,
  }) => _log('favorite_toggled', {
    'content_id': contentId,
    'content_type': contentType,
    'is_favorite': isFavorite.toString(),
  });

  @override
  Future<void> logAdInteraction({
    required String adUnitId,
    required String format,
    required String action,
  }) => _log('ad_interaction', {
    'ad_unit_id': adUnitId,
    'ad_format': format,
    'action': action,
  });

  @override
  Future<void> logLogin({required String method}) =>
      _log('login', {'method': method});

  @override
  Future<void> logReminderSet({
    required String contentType,
    required bool isEpisode,
  }) => _log('reminder_set', {
    'content_type': contentType,
    'is_episode': isEpisode.toString(),
  });

  @override
  Future<void> logNotificationPromptResult({
    required String result,
    required bool forced,
  }) => _log('notification_prompt_result', {
    'result': result,
    'forced': forced.toString(),
  });

  @override
  Future<void> logShare({
    required String contentType,
    required String itemId,
  }) => _log('share', {
    'content_type': contentType,
    'item_id': itemId,
    'method': 'share_sheet',
  });

  @override
  Future<void> logForceUpdateShown({
    required String currentVersion,
    required String requiredVersion,
  }) => _log('force_update_shown', {
    'current_version': currentVersion,
    'required_version': requiredVersion,
  });

  @override
  Future<void> logForceUpdateClicked({
    required String currentVersion,
    required String requiredVersion,
  }) => _log('force_update_clicked', {
    'current_version': currentVersion,
    'required_version': requiredVersion,
  });

  @override
  Future<void> logForceUpdateCompleted({
    required String fromVersion,
    required String toVersion,
  }) => _log('force_update_completed', {
    'from_version': fromVersion,
    'to_version': toVersion,
  });
}
