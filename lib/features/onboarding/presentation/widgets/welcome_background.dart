import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/onboarding/presentation/widgets/poster_waterfall.dart';

/// The poster waterfall, fading into the background from a quarter of the way
/// down so the text below stays readable.
class WelcomeBackground extends StatelessWidget {
  const WelcomeBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final background = context.colors.surfacePrimary;

    return Stack(
      fit: StackFit.expand,
      children: [
        // The gradient is 100% opaque below 48% height, so only the top half
        // ever needs poster tiles built, decoded, or scrolled.
        const FractionallySizedBox(
          heightFactor: 0.5,
          alignment: Alignment.topCenter,
          child: PosterWaterfall(),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [background.withValues(alpha: 0), background],
              stops: const [0.26, 0.48],
            ),
          ),
        ),
      ],
    );
  }
}
