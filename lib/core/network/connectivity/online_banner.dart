import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/connectivity/banner_base.dart';
import 'package:movify/l10n/app_localizations.dart';

class OnlineBanner extends StatelessWidget {
  const OnlineBanner({super.key});

  @override
  Widget build(BuildContext context) => BannerBase(
    color: context.colors.surfaceSuccess,
    icon: Icons.wifi_rounded,
    text: AppLocalizations.of(context)!.backOnline,
  );
}
