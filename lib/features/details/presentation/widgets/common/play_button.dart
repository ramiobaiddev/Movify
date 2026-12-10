import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle.dart';

class PlayButton extends StatelessWidget {
  const PlayButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: AppLocalizations.of(context)!.playTrailer,
    child: Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.full),
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: HeaderCircle(
              child: ExcludeSemantics(
                child: FaIcon(
                  FontAwesomeIcons.youtube,
                  color: context.colors.textOnImage,
                  size: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
