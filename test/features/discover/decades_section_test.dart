import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/theme/movify_theme.dart';
import 'package:movify/features/discover/presentation/widgets/decades_section.dart';

void main() {
  Future<void> pump(WidgetTester tester, ValueChanged<int> onTap) =>
      tester.pumpWidget(
        MaterialApp(
          theme: MovifyTheme.dark(),
          home: Scaffold(
            body: DecadesSection(decades: const [2020, 2010, 2000], onTap: onTap),
          ),
        ),
      );

  testWidgets('shows short numerals and the years of each decade', (
    tester,
  ) async {
    await pump(tester, (_) {});

    expect(find.text('20s'), findsOneWidget);
    expect(find.text('10s'), findsOneWidget);
    expect(find.text('00s'), findsOneWidget);
    expect(find.text('2020 – Now'), findsOneWidget);
    expect(find.text('2010 – 2019'), findsOneWidget);
    expect(find.text('2000 – 2009'), findsOneWidget);
  });

  testWidgets('tapping a decade reports its index', (tester) async {
    int? tapped;
    await pump(tester, (i) => tapped = i);

    await tester.tap(find.text('10s'));

    expect(tapped, 1);
  });
}
