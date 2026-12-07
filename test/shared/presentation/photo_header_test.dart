import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/headers/photo_header.dart';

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
}
