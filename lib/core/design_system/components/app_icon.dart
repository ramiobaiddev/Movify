import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/design_system/design_system.dart';

class AppIcon extends StatelessWidget {
  const AppIcon({super.key, this.size = 24});
  final double? size;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    final appIcon = isLight
        ? Assets.iconsAppIcon
        : Assets.iconsAppIconForeground;
    return ClipRRect(
      borderRadius: .circular(Radii.lg),
      child: Image.asset(appIcon, width: size, height: size),
    );
  }
}
