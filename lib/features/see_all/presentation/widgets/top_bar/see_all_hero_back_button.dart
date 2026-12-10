import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/collapsed_slot.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_back_button.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Crossfades between [HeaderCircleAction] over the expanded hero image and
/// [SeeAllBackButton] once the [SliverAppBar] collapses onto `surfacePrimary`.
class SeeAllHeroBackButton extends StatelessWidget {
  const SeeAllHeroBackButton({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final collapsed = isHeroBarCollapsed(context);

    return AnimatedCrossFade(
      duration: Motion.resolve(context, Motion.short),
      crossFadeState: collapsed
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      firstChild: HeaderCircleAction(
        icon: Icons.arrow_back_ios_rounded,
        label: AppLocalizations.of(context)!.back,
        onTap: onBack,
      ),
      secondChild: SizedBox.square(
        dimension: 48,
        child: Center(child: SeeAllBackButton(onTap: onBack)),
      ),
    );
  }
}
