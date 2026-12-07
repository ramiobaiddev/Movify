import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/l10n/app_localizations.dart';

class PlayButton extends StatelessWidget {
  const PlayButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: AppLocalizations.of(context)!.playTrailer,
    child: GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: FaIcon(
        FontAwesomeIcons.youtube,
        color: context.colors.textOnImage,
        size: 18,
      ),
    ),
  );
}
