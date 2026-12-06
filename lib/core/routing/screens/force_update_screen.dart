import 'package:flutter/material.dart';
import 'package:movify/constants/constant.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/poster_wall_background.dart';
import 'package:movify/core/routing/screens/widgets/version_diff_pills.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/extensions/launcher_helper.dart';

class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const PosterWallBackground(),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.xl,
                  vertical: Space.x2xl,
                ),
                child: StreamBuilder<void>(
                  stream: RemoteConfigService.instance.changes,
                  builder: (context, _) {
                    final remoteConfig = RemoteConfigService.instance;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Entrance(
                          child: Text(
                            local.forceUpdateTitle,
                            style: textTheme.headlineLarge?.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: Space.lg),
                        Entrance(
                          index: 1,
                          child: VersionDiffPills(
                            currentVersion: remoteConfig.currentAppVersion,
                            requiredVersion: remoteConfig.minRequiredVersion,
                          ),
                        ),
                        const SizedBox(height: Space.xl),
                        Entrance(
                          index: 2,
                          child: Text(
                            local.forceUpdateBody,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.textContrast,
                            ),
                          ),
                        ),
                        const SizedBox(height: Space.x3xl),
                        Entrance(
                          index: 3,
                          child: AppButton(
                            label: local.forceUpdateButton,
                            onPressed: () =>
                                context.openUrl(Constants.appLinlk),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
