import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';

/// What a reminder notification carries, so a tap knows where to go.
///
///   reminder:movies:7   one title -> its Details
///   reminders           several   -> the Coming up screen
sealed class ReminderPayload {
  const ReminderPayload();

  static const _single = 'reminder';
  static const _many = 'reminders';

  static String forSlot(ReminderSlot slot) {
    if (slot.reminders.length != 1) {
      return _many;
    }
    final reminder = slot.reminders.first;

    return '$_single:${reminder.contentType.name}:${reminder.id}';
  }

  /// True for payloads written by [forSlot].
  static bool isReminder(String? payload) =>
      payload != null && payload.startsWith(_single);

  /// Null when [payload] is not a reminder's.
  static ReminderPayload? parse(String? payload) {
    if (payload == _many) {
      return const OpenComingUp();
    }
    final parts = payload?.split(':');
    if (parts == null || parts.length != 3 || parts.first != _single) {
      return null;
    }
    final type = ContentType.values.asNameMap()[parts[1]];
    final id = int.tryParse(parts[2]);
    if (type == null || id == null) {
      return null;
    }

    return OpenTitle(type, id);
  }
}

class OpenTitle extends ReminderPayload {
  const OpenTitle(this.contentType, this.id);

  final ContentType contentType;
  final int id;
}

class OpenComingUp extends ReminderPayload {
  const OpenComingUp();
}
