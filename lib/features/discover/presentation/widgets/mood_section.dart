import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/discover/presentation/models/mood.dart';
import 'package:movify/features/discover/presentation/widgets/mode_tile.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

/// Full-width tonal rows on phone (2-column grid on tablet), one per [Mood].
class MoodSection extends StatelessWidget {
  const MoodSection({super.key, required this.onTap});

  final ValueChanged<Mood> onTap;

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.widthOf(context) >= SizeConfig.tablet;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(l10n.pickAMood),
        const SizedBox(height: Space.lg),
        if (isTablet)
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: Space.sm,
            crossAxisSpacing: Space.md,
            childAspectRatio: 4.8,
            children: [
              for (final mood in Mood.values)
                MoodTile(mood: mood, onTap: () => onTap(mood)),
            ],
          )
        else
          Column(
            spacing: Space.sm,
            children: [
              for (final mood in Mood.values)
                MoodTile(mood: mood, onTap: () => onTap(mood)),
            ],
          ),
      ],
    );
  }
}
