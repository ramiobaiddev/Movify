import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/expandable_text.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

class StorylineSection extends StatelessWidget {
  const StorylineSection({super.key, required this.overview});

  final String overview;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(local.storyLine),
        const SizedBox(height: Space.sm),
        ExpandableText(text: overview),
      ],
    );
  }
}
