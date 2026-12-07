import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/favorite/presentation/cubits/sign_in_prompt_cubit.dart';
import 'package:movify/features/favorite/presentation/widgets/favorite_status_badge.dart';
import 'package:movify/features/favorite/presentation/widgets/favorites_tab.dart';
import 'package:movify/l10n/app_localizations.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) => SignInPromptCubit(),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Space.lg,
                    vertical: Space.md,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(local.favorites, style: textTheme.titleLarge),
                      const FavoriteStatusBadge(),
                    ],
                  ),
                ),
                TabBar(
                  labelColor: colors.textPrimary,
                  unselectedLabelColor: colors.textContrast,
                  labelStyle: textTheme.titleSmall,
                  indicatorColor: colors.primaryDefault,
                  dividerColor: colors.surfaceDivider,
                  tabs: [
                    Tab(text: local.movies),
                    Tab(text: local.series),
                  ],
                ),
                const Expanded(
                  child: TabBarView(
                    children: [
                      FavoritesTab(kind: ContentType.movies),
                      FavoritesTab(kind: ContentType.series),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
