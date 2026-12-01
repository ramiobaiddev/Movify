import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/headers/photo_header.dart';
import 'package:movify/shared/presentation/widgets/headers/scroll_parallax.dart';

Widget _host(Widget child) => MaterialApp(
  theme: ThemeData(extensions: const [AppColors.dark]),
  home: Scaffold(body: child),
);

PhotoHeader _header({Object? heroTag}) => PhotoHeader(
  backdropUrl: null,
  portraitUrl: null,
  portraitHeroTag: heroTag,
  onBack: () {},
);

void main() {
  group('PhotoHeader', () {
    testWidgets('the portrait is a Hero when it has a tag', (tester) async {
      await tester.pumpWidget(_host(_header(heroTag: 'row-movies-1')));

      expect(find.byType(Hero), findsOneWidget);
      expect(tester.widget<Hero>(find.byType(Hero)).tag, 'row-movies-1');
    });

    testWidgets('the portrait is still without a tag', (tester) async {
      await tester.pumpWidget(_host(_header()));

      expect(find.byType(Hero), findsNothing);
    });
  });

  group('ScrollParallax', () {
    Widget scrolling() => _host(
      CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: ScrollParallax(child: SizedBox(height: 100, key: Key('p'))),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 2000)),
        ],
      ),
    );

    testWidgets('trails the scroll by its factor', (tester) async {
      await tester.pumpWidget(scrolling());
      final start = tester.getTopLeft(find.byKey(const Key('p'))).dy;

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -100));
      await tester.pump();

      // Scrolled up by 100, then moved back down by 0.35 * 100.
      expect(tester.getTopLeft(find.byKey(const Key('p'))).dy, start - 65);
    });

    testWidgets('stays put with reduced motion', (tester) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: scrolling(),
        ),
      );
      final start = tester.getTopLeft(find.byKey(const Key('p'))).dy;

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -100));
      await tester.pump();

      expect(tester.getTopLeft(find.byKey(const Key('p'))).dy, start - 100);
    });
  });
}
