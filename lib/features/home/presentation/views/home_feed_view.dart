import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/language/presentation/cubits/language_cubit.dart';
import 'package:movify/core/services/app_review_service.dart';
import 'package:movify/core/services/app_update_service.dart';
import 'package:movify/features/home/presentation/views/home_feed_view_body.dart';
import 'package:movify/l10n/app_localizations.dart';

class HomeFeedView extends StatefulWidget {
  const HomeFeedView({super.key});

  @override
  State<HomeFeedView> createState() => _HomeFeedViewState();
}

class _HomeFeedViewState extends State<HomeFeedView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        getIt<AppReviewService>().recordAppOpenMilestone();
        getIt<AppUpdateService>().checkForUpdate(
          immediate: true,
          onFlexibleUpdateDownloaded: () {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppLocalizations.of(context)!.updateDownloadedSuccessfully),
                  behavior: SnackBarBehavior.floating,
                  showCloseIcon: true,
                  action: SnackBarAction(
                    label: AppLocalizations.of(context)!.restart,
                    onPressed: () =>
                        getIt<AppUpdateService>().completeFlexibleUpdate(),
                  ),
                  duration: const Duration(seconds: 10),
                ),
              );
            }
          },
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final languageCode = context.select<LanguageCubit, String>(
      (cubit) => cubit.state.locale.languageCode,
    );

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: SafeArea(
        bottom: false,
        child: HomeFeedViewBody(key: ValueKey('home-feed-$languageCode')),
      ),
    );
  }
}
