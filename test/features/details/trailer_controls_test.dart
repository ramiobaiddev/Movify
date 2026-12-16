import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movify/core/design_system/theme/movify_theme.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_bottom_bar.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_controls.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_error_overlay.dart';
import 'package:youtube_player/youtube_player.dart';

class _MockYoutubePlayerController extends Mock
    implements YoutubePlayerController {}

Widget _wrap(Widget child, {Size size = const Size(400, 225)}) => MaterialApp(
  theme: MovifyTheme.dark(),
  home: Scaffold(
    body: Center(
      child: SizedBox(width: size.width, height: size.height, child: child),
    ),
  ),
);

void main() {
  late _MockYoutubePlayerController controller;

  setUp(() {
    controller = _MockYoutubePlayerController();
    when(
      () => controller.videoStateStream,
    ).thenAnswer((_) => const Stream<YoutubeVideoState>.empty());
    when(() => controller.duration).thenReturn(120);
    when(() => controller.currentTime).thenReturn(10);
  });

  testWidgets('shows loading indicator while player is not ready', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        TrailerControls(
          controller: controller,
          value: const YoutubePlayerValue(),
          youtubeKey: 'abc123',
          isFullscreen: false,
          isMini: false,
          onToggleFullscreen: () {},
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byType(TrailerBottomBar), findsOneWidget);
  });

  testWidgets('toggles play/pause and fullscreen when ready', (tester) async {
    var fullscreenToggled = false;
    await tester.pumpWidget(
      _wrap(
        TrailerControls(
          controller: controller,
          value: const YoutubePlayerValue(
            isReady: true,
            playerState: PlayerState.paused,
            metaData: YoutubeMetaData(duration: Duration(seconds: 120)),
          ),
          youtubeKey: 'abc123',
          isFullscreen: false,
          isMini: false,
          onToggleFullscreen: () => fullscreenToggled = true,
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.play_arrow_rounded));
    verify(() => controller.playVideo()).called(1);

    await tester.tap(find.byIcon(Icons.fullscreen_rounded));
    expect(fullscreenToggled, isTrue);
  });

  testWidgets('shows error overlay and retries on tap', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TrailerControls(
          controller: controller,
          value: const YoutubePlayerValue(isReady: true),
          youtubeKey: 'abc123',
          isFullscreen: false,
          isMini: false,
          onToggleFullscreen: () {},
        ),
      ),
    );

    expect(find.byType(TrailerErrorOverlay), findsOneWidget);
    await tester.tap(find.text('Retry'));
    verify(() => controller.loadVideoById(videoId: 'abc123')).called(1);
  });

  testWidgets('hides bottom bar in mini-player mode', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TrailerControls(
          controller: controller,
          value: const YoutubePlayerValue(
            isReady: true,
            playerState: PlayerState.playing,
          ),
          youtubeKey: 'abc123',
          isFullscreen: false,
          isMini: true,
          onToggleFullscreen: () {},
        ),
        size: const Size(220, 124),
      ),
    );

    expect(find.byType(TrailerBottomBar), findsNothing);
    expect(find.byIcon(Icons.pause_rounded), findsOneWidget);
  });
}
