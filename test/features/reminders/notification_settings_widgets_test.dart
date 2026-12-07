import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/presentation/widgets/notification_toggle_tile.dart';
import 'package:movify/features/reminders/presentation/widgets/remind_time_tile.dart';
import 'package:movify/features/reminders/presentation/widgets/remind_when_card.dart';

Widget _wrap(Widget child) =>
    MaterialApp(home: Scaffold(body: Center(child: child)));

void main() {
  testWidgets('RemindWhenCard reports the tapped option', (tester) async {
    RemindWhen? picked;
    await tester.pumpWidget(
      _wrap(
        RemindWhenCard(
          selected: RemindWhen.onTheDay,
          onChanged: (when) => picked = when,
        ),
      ),
    );

    await tester.tap(find.text('1 day before'));

    expect(picked, RemindWhen.dayBefore);
  });

  testWidgets('NotificationToggleTile flips its switch', (tester) async {
    bool? value;
    await tester.pumpWidget(
      _wrap(
        NotificationToggleTile(
          icon: Icons.notifications_none_rounded,
          title: 'Reminders',
          subtitle: 'Releases you asked to be reminded about.',
          value: true,
          onChanged: (v) => value = v,
        ),
      ),
    );

    await tester.tap(find.byType(Switch));

    expect(value, isFalse);
  });

  testWidgets('RemindTimeTile shows the time and returns the picked one', (
    tester,
  ) async {
    TimeOfDay? picked;
    await tester.pumpWidget(
      _wrap(
        RemindTimeTile(
          time: const TimeOfDay(hour: 9, minute: 0),
          onChanged: (t) => picked = t,
        ),
      ),
    );

    expect(find.text('9:00 AM'), findsOneWidget);

    await tester.tap(find.text('At'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(picked, const TimeOfDay(hour: 9, minute: 0));
  });
}
