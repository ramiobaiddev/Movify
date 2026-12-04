/// What Movify reports to analytics. Cubits take this as an optional
/// dependency, so tests run without Firebase.
abstract interface class AppAnalytics {
  /// A movie or series details screen finished loading.
  Future<void> logContentViewed({
    required int contentId,
    required String contentType,
  });

  /// [term] is a distinct search; [tab] is the results tab it ran on.
  Future<void> logSearch({required String term, required String tab});

  Future<void> logFavoriteToggled({
    required int contentId,
    required String contentType,
    required bool isFavorite,
  });

  /// [format] is `banner` or `interstitial`; [action] is `impression`,
  /// `clicked` or `failed_to_load`.
  Future<void> logAdInteraction({
    required String adUnitId,
    required String format,
    required String action,
  });

  Future<void> logLogin({required String method});

  /// The user tapped Remind me. Automatic reminders are not reported.
  Future<void> logReminderSet({
    required String contentType,
    required bool isEpisode,
  });

  /// [result] is `granted`, `denied`, `opened_settings` or `dismissed`;
  /// [forced] is true when the user asked for the prompt.
  Future<void> logNotificationPromptResult({
    required String result,
    required bool forced,
  });

  /// The share sheet was opened for [itemId] of [contentType].
  Future<void> logShare({required String contentType, required String itemId});
}
