import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

Widget _host(Widget child, {bool reduced = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduced),
    child: Scaffold(body: Center(child: child)),
  ),
);

const _box = SizedBox(width: 50, height: 50);

Finder get _opacity =>
    find.descendant(of: find.byType(Entrance), matching: find.byType(Opacity));

void main() {
  group('Motion', () {
    test('stagger delay grows by one step per item', () {
      expect(Motion.staggerDelay(0), Duration.zero);
      expect(Motion.staggerDelay(3), Motion.staggerStep * 3);
    });
  });

  group('Motion.resolve', () {
    testWidgets('is the duration, or zero under reduced motion', (
      tester,
    ) async {
      late Duration normal;
      late Duration reduced;
      await tester.pumpWidget(
        _host(
          Builder(
            builder: (context) {
              normal = Motion.resolve(context, Motion.short);
              return const SizedBox();
            },
          ),
        ),
      );
      await tester.pumpWidget(
        _host(
          Builder(
            builder: (context) {
              reduced = Motion.resolve(context, Motion.short);
              return const SizedBox();
            },
          ),
          reduced: true,
        ),
      );

      expect(normal, Motion.short);
      expect(reduced, Duration.zero);
    });
  });

  group('PressFeedback', () {
    testWidgets('scales down while pressed and back on release', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(PressFeedback(onTap: () {}, child: _box)),
      );
      double scale() =>
          tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;

      expect(scale(), 1);
      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(PressFeedback)),
      );
      await tester.pump();
      expect(scale(), Motion.pressScale);

      await gesture.up();
      await tester.pump();
      expect(scale(), 1);
    });

    testWidgets('does not scale with reduced motion but still taps', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        _host(PressFeedback(onTap: () => taps++, child: _box), reduced: true),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(PressFeedback)),
      );
      await tester.pump();
      expect(
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
        1,
      );
      await gesture.up();
      expect(taps, 1);
    });

    testWidgets('does not scale without a tap handler', (tester) async {
      await tester.pumpWidget(
        _host(const PressFeedback(child: _box)),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(PressFeedback)),
      );
      await tester.pump();
      expect(
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
        1,
      );
      await gesture.up();
    });
  });

  group('Entrance', () {
    testWidgets('starts hidden and ends fully visible', (tester) async {
      await tester.pumpWidget(_host(const Entrance(child: Text('hi'))));

      expect(tester.widget<Opacity>(_opacity).opacity, 0);

      await tester.pumpAndSettle();
      expect(tester.widget<Opacity>(_opacity).opacity, 1);
    });

    testWidgets('a later index starts later', (tester) async {
      await tester.pumpWidget(
        _host(const Entrance(index: 4, child: Text('hi'))),
      );

      await tester.pump(Motion.staggerDelay(4) ~/ 2);
      expect(tester.widget<Opacity>(_opacity).opacity, 0);

      await tester.pumpAndSettle();
      expect(tester.widget<Opacity>(_opacity).opacity, 1);
    });

    testWidgets('items past the stagger limit appear at once', (tester) async {
      await tester.pumpWidget(
        _host(
          const Entrance(index: Motion.staggerMaxItems, child: Text('hi')),
        ),
      );

      expect(_opacity, findsNothing);
      expect(find.text('hi'), findsOneWidget);
    });

    testWidgets('appears at once with reduced motion', (tester) async {
      await tester.pumpWidget(
        _host(const Entrance(child: Text('hi')), reduced: true),
      );

      expect(_opacity, findsNothing);
      expect(find.text('hi'), findsOneWidget);
    });
  });
}
