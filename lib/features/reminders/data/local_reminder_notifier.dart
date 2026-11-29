import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:timezone/timezone.dart' as tz;

/// Schedules reminders with the local notifications plugin. Nothing here needs
/// a server, so it works offline and for guests.
///
/// Alarms are inexact: Android may delay one by a few minutes to save battery,
/// and in return no exact-alarm permission is needed.
class LocalReminderNotifier implements ReminderNotifier {
  LocalReminderNotifier(this._plugin);

  static const _channel = AndroidNotificationChannel(
    'release_reminders',
    'Release reminders',
    description: 'Tells you when a movie or episode you follow comes out.',
    importance: Importance.high,
  );

  final FlutterLocalNotificationsPlugin _plugin;

  @override
  Future<void> schedule(List<ReminderSlot> slots) async {
    await cancelAll();

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.createNotificationChannel(_channel);

    for (final slot in slots) {
      await _plugin.zonedSchedule(
        id: slot.notificationId,
        title: _title(slot),
        body: _body(slot),
        // Only the instant matters, so UTC avoids needing the device zone.
        scheduledDate: tz.TZDateTime.from(slot.fireAt, tz.UTC),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            importance: Importance.high,
            priority: Priority.high,
            icon: '@drawable/ic_launcher_monochrome',
            styleInformation: slot.reminders.length > 1
                ? InboxStyleInformation(
                    slot.reminders.map((r) => r.label).toList(),
                  )
                : null,
          ),
          iOS: const DarwinNotificationDetails(sound: 'default'),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: ReminderPayload.forSlot(slot),
      );
    }
  }

  /// Cancels only reminder notifications, not pushes shown by the app.
  @override
  Future<void> cancelAll() async {
    final pending = await _plugin.pendingNotificationRequests();
    for (final request in pending) {
      if (ReminderPayload.isReminder(request.payload)) {
        await _plugin.cancel(id: request.id);
      }
    }
  }

  String _when(ReminderSlot slot) => slot.daysAhead == 0 ? 'today' : 'tomorrow';

  String _title(ReminderSlot slot) => slot.reminders.length == 1
      ? '${slot.reminders.first.label} is out ${_when(slot)}'
      : '${slot.reminders.length} releases ${_when(slot)}';

  String _body(ReminderSlot slot) => slot.reminders.length == 1
      ? 'Tap to see the details.'
      : slot.reminders.map((r) => r.label).join(', ');
}
