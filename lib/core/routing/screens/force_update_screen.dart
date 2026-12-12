import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/constant.dart';
import 'package:movify/core/analytics/force_update_tracker.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/poster_wall_background.dart';
import 'package:movify/core/routing/screens/widgets/version_diff_pills.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/extensions/launcher_helper.dart';

class ForceUpdateScreen extends StatefulWidget {
  const ForceUpdateScreen({super.key});

  // Opens the App Store search for Movify until `ios_store_url` is set.
  static const _iosSearch =
      'itms-apps://search.itunes.apple.com/WebObjects/MZSearch.woa/wa/search'
      '?media=software&term=Movify';

  static String _storeUrl() {
    if (!Platform.isIOS) {
      return Constants.appLinlk;
    }
    final url = RemoteConfigService.instance.iosStoreUrl;

    return url.isEmpty ? _iosSearch : url;
  }

  @override
  State<ForceUpdateScreen> createState() => _ForceUpdateScreenState();
}

class _ForceUpdateScreenState extends State<ForceUpdateScreen> {
  @override
  void initState() {
    super.initState();
    final remoteConfig = RemoteConfigService.instance;
    unawaited(
      ForceUpdateTracker.markPromptShown(
        currentVersion: remoteConfig.currentAppVersion,
        requiredVersion: remoteConfig.minRequiredVersion,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;
    final side = MediaQuery.widthOf(context) >= 600
        ? Space.x4xl + Space.x2xl
        : Space.xl;

    // There is nothing behind this screen to go back to.
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: colors.surfacePrimary,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const PosterWallBackground(),
            SafeArea(
              child: Align(
                alignment: AlignmentDirectional.bottomStart,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: side,
                    vertical: Space.x2xl,
                  ),
                  // Anchored to the bottom; scrolls when large text makes
                  // it taller than the screen.
                  child: SingleChildScrollView(
                    reverse: true,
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
                                requiredVersion:
                                    remoteConfig.minRequiredVersion,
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
                                onPressed: () {
                                  unawaited(
                                    ForceUpdateTracker.logButtonClicked(
                                      currentVersion:
                                          remoteConfig.currentAppVersion,
                                      requiredVersion:
                                          remoteConfig.minRequiredVersion,
                                    ),
                                  );
                                  context.openUrl(
                                    ForceUpdateScreen._storeUrl(),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
