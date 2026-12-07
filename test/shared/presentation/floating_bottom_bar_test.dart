import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/theme/movify_theme.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar.dart';
import 'package:movify/shared/presentation/widgets/navigation/bottom_bar_collapse_controller.dart';

void main() {
  group('BottomBarCollapseController', () {
    late BottomBarCollapseController controller;

    void scroll(double pixels, double delta, {double max = 1000}) =>
        controller.scrolled(pixels: pixels, delta: delta, maxExtent: max);

    setUp(() => controller = BottomBarCollapseController());
    tearDown(() => controller.dispose());

    test('is wide at rest', () {
      expect(controller.collapsed, isFalse);
    });

    test('collapses after scrolling down far enough, not before', () {
      scroll(10, 10);
      scroll(20, 10);
      expect(controller.collapsed, isFalse);

      scroll(30, 10);
      expect(controller.collapsed, isTrue);
    });

    test('expands again after a short scroll back up', () {
      scroll(100, 100);
      expect(controller.collapsed, isTrue);

      scroll(95, -5);
      expect(controller.collapsed, isTrue);

      scroll(91, -4);
      expect(controller.collapsed, isFalse);
    });

    test('expands when the top is reached', () {
      scroll(100, 100);
      scroll(0, -100);

      expect(controller.collapsed, isFalse);
    });

    test('a change of direction starts the count again', () {
      scroll(20, 20);
      scroll(18, -2);
      scroll(38, 20);

      expect(controller.collapsed, isFalse);
    });

    test('ignores lists too short to scroll, and the bounce past the end', () {
      scroll(30, 30, max: 40);
      expect(controller.collapsed, isFalse);

      scroll(1100, 100);
      expect(controller.collapsed, isFalse);
    });

    test('expand() brings the wide bar back, e.g. on a tab change', () {
      scroll(100, 100);
      controller.expand();

      expect(controller.collapsed, isFalse);
    });

    testWidgets('follows vertical scrolling and ignores sideways rows', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: NotificationListener<ScrollNotification>(
            onNotification: controller.onNotification,
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      for (var i = 0; i < 30; i++) const SizedBox(height: 100),
                    ],
                  ),
                ),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (var i = 0; i < 30; i++) const SizedBox(width: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      final list = find.byType(ListView).first;
      final row = find.byType(ListView).last;

      await tester.drag(row, const Offset(-300, 0));
      await tester.pump();
      expect(controller.collapsed, isFalse);

      await tester.drag(list, const Offset(0, -200));
      await tester.pump();
      expect(controller.collapsed, isTrue);

      await tester.drag(list, const Offset(0, 100));
      await tester.pump();
      expect(controller.collapsed, isFalse);
    });
  });

  group('FloatingBottomBar', () {
    const bar = ValueKey('floating-bottom-bar');

    Future<void> pump(WidgetTester tester, {required bool collapsed}) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: MovifyTheme.dark(),
          home: Scaffold(
            bottomNavigationBar: FloatingBottomBar(
              collapsed: collapsed,
              currentIndex: 0,
              onTap: (_) {},
              destinations: [
                for (final label in [
                  'Home',
                  'Discover',
                  'Favorites',
                  'Profile',
                ])
                  FloatingBottomBarDestination(
                    label: label,
                    selectedIcon: Icons.circle,
                    unselectedIcon: Icons.circle_outlined,
                  ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    double width(WidgetTester tester) => tester.getSize(find.byKey(bar)).width;

    testWidgets('takes 90% of the screen at rest and shrinks when collapsed', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await pump(tester, collapsed: false);
      final wide = width(tester);
      expect(wide, closeTo(324, 0.5));

      await pump(tester, collapsed: true);
      expect(width(tester), lessThan(wide - 10));

      await pump(tester, collapsed: false);
      expect(width(tester), closeTo(wide, 0.5));
    });

    testWidgets('keeps the same height wide or collapsed', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await pump(tester, collapsed: false);
      final wideHeight = tester.getSize(find.byKey(bar)).height;

      await pump(tester, collapsed: true);
      expect(tester.getSize(find.byKey(bar)).height, wideHeight);
    });

    testWidgets('on a tablet it keeps its width at rest and shrinks too', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await pump(tester, collapsed: false);
      final wide = width(tester);
      expect(wide, closeTo(500, 0.5));

      await pump(tester, collapsed: true);
      expect(width(tester), lessThan(wide - 10));

      await pump(tester, collapsed: false);
      expect(width(tester), closeTo(wide, 0.5));
    });

    testWidgets('on a big tablet the wide bar stops at 640', (tester) async {
      tester.view.physicalSize = const Size(1200, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await pump(tester, collapsed: false);

      expect(width(tester), closeTo(640, 0.5));
    });
  });
}
