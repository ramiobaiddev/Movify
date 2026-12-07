import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/details/episode_banner.dart';

/// Shared wide-banner card container used by `LastAiredCard` and
/// `NextEpisodeCard`.
class EpisodeBannerCard extends StatelessWidget {
  const EpisodeBannerCard({
    super.key,
    required this.label,
    required this.surfaceColor,
    required this.child,
    this.imagePath,
    this.fallbackPath,
    this.trailing,
  });

  final String label;
  final Color surfaceColor;
  final Widget child;
  final String? imagePath;
  final String? fallbackPath;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => HairlineFrame(
    child: ColoredBox(
      color: surfaceColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EpisodeBanner(
            label: label,
            fadeColor: surfaceColor,
            imagePath: imagePath,
            fallbackPath: fallbackPath,
            trailing: trailing,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              Space.lg,
            ),
            child: child,
          ),
        ],
      ),
    ),
  );
}
