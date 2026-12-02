import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// "We'll notify you on Nov 25 at 9:00 AM · Change", or a prompt to turn
/// reminders back on when the user switched them off in settings.
class ReminderNote extends StatelessWidget {
  const ReminderNote({super.key, required this.reminder, required this.prefs});

  final Reminder reminder;
  final NotificationPrefs prefs;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final fireAt = prefs.fireTimeFor(reminder.releaseDate);
    final time = TimeOfDay.fromDateTime(fireAt).format(context);
    final message = !prefs.remindersEnabled
        ? 'Reminders are off'
        : fireAt.isAfter(DateTime.now())
        ? "We'll notify you on ${DateFormat('MMM d').format(fireAt)} at $time"
        : 'Reminder time passed ($time)';

    return Text.rich(
      TextSpan(
        style: text.bodySmall?.copyWith(color: colors.textContrast),
        children: [
          TextSpan(text: '$message · '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () => context.pushNamed(RouteName.notificationsSettings),
              child: Text(
                prefs.remindersEnabled ? 'Change' : 'Turn on',
                style: text.bodySmall?.copyWith(color: colors.primary300),
              ),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
