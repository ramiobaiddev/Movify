import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/theme/movify_theme.dart';
import 'package:movify/features/home/presentation/widgets/notification_squircle_button.dart';
import 'package:movify/features/reminders/presentation/core/bell_ring_tracker.dart';

void main() {
  group('BellRingTracker', () {
    late BellRingTracker tracker;

    bool update(int count, {bool loaded = true, bool foreground = true}) =>
        tracker.update(count: count, loaded: loaded, foreground: foreground);

    setUp(() => tracker = BellRingTracker());

    test('the first load settles quietly, even with things unread', () {
      expect(update(0, loaded: false), isFalse);
      expect(update(3), isFalse);
    });

    test('rings once for each rise', () {
      update(0);

      expect(update(1), isTrue);
      expect(update(1), isFalse);
      expect(update(3), isTrue);
    });

    test('does not ring when the number drops, or for the same number again', () {
      update(3);

      expect(update(0), isFalse);
      expect(update(0), isFalse);
      expect(update(1), isTrue);
    });

    test('does not ring while a list is still loading', () {
      update(0);

      expect(update(5, loaded: false), isFalse);
      expect(update(5), isTrue);
    });

    test('a rise in the background rings once the app is back', () {
      update(0);

      expect(update(2, foreground: false), isFalse);
      expect(tracker.resume(), isTrue);
      expect(tracker.resume(), isFalse);
    });

    test('a rise after the app is back does not ring a second time', () {
      update(0);
      update(1, foreground: false);

      expect(update(2), isTrue);
      expect(tracker.resume(), isFalse);
    });
  });

  group('NotificationSquircleButton', () {
    const swing = ValueKey('bell-swing');

    Future<void> pump(
      WidgetTester tester, {
      required int ringTick,
      int unreadCount = 0,
      bool reducedMotion = false,
    }) => tester.pumpWidget(
      MaterialApp(
        theme: MovifyTheme.dark(),
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(disableAnimations: reducedMotion),
            child: Scaffold(
              body: Center(
                child: NotificationSquircleButton(
                  onTap: () {},
                  unreadCount: unreadCount,
                  ringTick: ringTick,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    /// Sine of the bell's tilt: 0 when it rests.
    double tilt(WidgetTester tester) =>
        tester.widget<Transform>(find.byKey(swing)).transform.entry(1, 0);

    testWidgets('rests until the tick goes up, then swings and settles', (
      tester,
    ) async {
      await pump(tester, ringTick: 0);
      expect(tilt(tester), closeTo(0, 1e-9));

      await pump(tester, ringTick: 1);
      await tester.pump(const Duration(milliseconds: 100));
      expect(tilt(tester).abs(), greaterThan(0.05));

      await tester.pumpAndSettle();
      expect(tilt(tester), closeTo(0, 1e-9));
    });

    testWidgets('a new tick while swinging starts the ring over', (tester) async {
      await pump(tester, ringTick: 0);
      await pump(tester, ringTick: 1);
      await tester.pump(const Duration(milliseconds: 600));

      await pump(tester, ringTick: 2);
      await tester.pump(const Duration(milliseconds: 100));

      expect(tilt(tester).abs(), greaterThan(0.05));
      await tester.pumpAndSettle();
    });

    testWidgets('stays still when the system asks for reduced motion', (
      tester,
    ) async {
      await pump(tester, ringTick: 0, reducedMotion: true);
      await pump(tester, ringTick: 1, reducedMotion: true);
      await tester.pump(const Duration(milliseconds: 100));

      expect(tilt(tester), closeTo(0, 1e-9));
    });

    testWidgets('shows the number on the bell, and +9 above nine', (
      tester,
    ) async {
      await pump(tester, ringTick: 0, unreadCount: 4);
      await tester.pumpAndSettle();
      expect(find.text('4'), findsOneWidget);

      await pump(tester, ringTick: 0, unreadCount: 14);
      await tester.pumpAndSettle();
      expect(find.text('+9'), findsOneWidget);

      await pump(tester, ringTick: 0);
      await tester.pumpAndSettle();
      expect(find.byType(Text), findsNothing);
    });
  });
}
