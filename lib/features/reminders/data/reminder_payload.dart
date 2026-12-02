import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';

/// What a reminder notification carries, so a tap knows where to go.
///
///   reminder:movies:7         one movie/series -> its Details
///   reminder:series:7:2:5     one episode      -> Episode screen
///   reminders                 digest of 2+     -> Coming up
sealed class ReminderPayload {
  const ReminderPayload();

  static const _single = 'reminder';
  static const comingUp = 'reminders';

  static String forSlot(ReminderSlot slot) {
    final r = slot.reminder;
    if (r.isEpisode) {
      return '$_single:${r.contentType.name}:${r.id}:${r.seasonNumber}:${r.episodeNumber}';
    }

    return '$_single:${r.contentType.name}:${r.id}';
  }

  /// True for payloads written by [forSlot] or [comingUp].
  static bool isReminder(String? payload) =>
      payload != null && payload.startsWith(_single);

  /// Null when [payload] is not a reminder's.
  static ReminderPayload? parse(String? payload) {
    if (payload == comingUp) {
      return const OpenComingUp();
    }
    final parts = payload?.split(':');
    if (parts == null || parts.first != _single) {
      return null;
    }
    if (parts.length != 3 && parts.length != 5) {
      return null;
    }

    final type = ContentType.values.asNameMap()[parts[1]];
    final id = int.tryParse(parts[2]);
    if (type == null || id == null) {
      return null;
    }

    if (parts.length == 5) {
      final season = int.tryParse(parts[3]);
      final episode = int.tryParse(parts[4]);
      if (season == null || episode == null) {
        return null;
      }

      return OpenTitle(type, id, seasonNumber: season, episodeNumber: episode);
    }

    return OpenTitle(type, id);
  }
}

class OpenTitle extends ReminderPayload {
  const OpenTitle(
    this.contentType,
    this.id, {
    this.seasonNumber,
    this.episodeNumber,
  });

  final ContentType contentType;
  final int id;
  final int? seasonNumber;
  final int? episodeNumber;

  bool get isEpisode => seasonNumber != null && episodeNumber != null;
}

class OpenComingUp extends ReminderPayload {
  const OpenComingUp();
}
