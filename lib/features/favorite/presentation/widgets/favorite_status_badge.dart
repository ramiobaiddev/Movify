import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Top-right status: where the favorites are stored right now.
class FavoriteStatusBadge extends StatelessWidget {
  const FavoriteStatusBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return BlocSelector<FavoriteCubit, FavoriteState, bool?>(
      selector: (state) => state is FavoriteLoaded ? state.isGuest : null,
      builder: (context, isGuest) {
        if (isGuest == null) {
          return const SizedBox.shrink();
        }
        final color = isGuest ? colors.textContrast : colors.surfaceSuccess;

        return Row(
          mainAxisSize: MainAxisSize.min,
          spacing: Space.sm,
          children: [
            Icon(
              isGuest ? Icons.cloud_off_outlined : Icons.cloud_done_outlined,
              color: color,
              size: 18,
            ),
            Text(
              isGuest
                  ? AppLocalizations.of(context)!.savedOnPhone
                  : AppLocalizations.of(context)!.synced,
              style: textTheme.labelSmall?.copyWith(color: color),
            ),
          ],
        );
      },
    );
  }
}
