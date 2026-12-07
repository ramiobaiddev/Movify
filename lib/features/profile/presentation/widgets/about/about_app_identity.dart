import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/app_icon.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// App identity header matching Figma node `573:4346`.
/// Displays 80x80 app icon, app name, and version number.
class AboutAppIdentity extends StatelessWidget {
  const AboutAppIdentity({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    final packageInfo = getIt.isRegistered<PackageInfo>()
        ? getIt<PackageInfo>()
        : null;
    final version = packageInfo?.version ?? '1.0.1';
    final build = packageInfo?.buildNumber;
    final label = build != null && build.isNotEmpty
        ? '${l10n.version} $version ($build)'
        : '${l10n.version} $version';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppIcon(size: 80),
        const SizedBox(height: Space.md),
        Text('Movify', style: textTheme.titleLarge),
        const SizedBox(height: Space.xsm),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(color: colors.textContrast),
        ),
      ],
    );
  }
}
