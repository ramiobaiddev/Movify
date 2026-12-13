import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/language/presentation/cubits/language_cubit.dart';
import 'package:movify/core/services/app_review_service.dart';
import 'package:movify/core/services/app_update_service.dart';
import 'package:movify/features/home/presentation/views/home_feed_view_body.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/utils/show_snack_bar.dart';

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
              final local = AppLocalizations.of(context)!;
              showSnackBar(
                context,
                text: local.updateDownloadedSuccessfully,
                icon: Icons.system_update_rounded,
                showCloseIcon: true,
                duration: const Duration(seconds: 10),
                action: SnackBarAction(
                  label: local.restart,
                  onPressed: () =>
                      getIt<AppUpdateService>().completeFlexibleUpdate(),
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
