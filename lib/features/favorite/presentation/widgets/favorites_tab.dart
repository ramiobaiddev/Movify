import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/paging/widgets/paged_error_view.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
import 'package:movify/features/favorite/presentation/models/favorite_sort.dart';
import 'package:movify/features/favorite/presentation/widgets/favorite_tab_skeleton.dart';
import 'package:movify/features/favorite/presentation/widgets/favorites_loaded_body.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_selection_bottom_sheet.dart';
import 'package:movify/shared/presentation/widgets/layout/keep_alive_wrapper.dart';

/// One tab (movies or series) of the Favorites screen. Each tab keeps its own
/// sort.
class FavoritesTab extends StatefulWidget {
  const FavoritesTab({super.key, required this.kind});

  final ContentType kind;

  @override
  State<FavoritesTab> createState() => _FavoritesTabState();
}

class _FavoritesTabState extends State<FavoritesTab> {
  FavoriteSort _sort = FavoriteSort.recentlyAdded;

  Future<void> _pickSort() async {
    final local = AppLocalizations.of(context)!;
    final picked = await AppSelectionBottomSheet.show<FavoriteSort>(
      context,
      title: local.sortBy,
      options: [
        for (final s in FavoriteSort.values)
          AppSelectionOption(s.localizedLabel(local), s),
      ],
      selectedValue: _sort,
    );
    if (picked != null && mounted) {
      setState(() => _sort = picked);
    }
  }

  @override
  Widget build(BuildContext context) => KeepAliveWrapper(
    child: BlocBuilder<FavoriteCubit, FavoriteState>(
      builder: (context, state) => switch (state) {
        FavoriteInitial() || FavoriteLoading() => const FavoriteTabSkeleton(),
        FavoriteError(:final message) => PagedErrorView(
          message: message,
          onRetry: context.read<FavoriteCubit>().loadFavorites,
        ),
        FavoriteLoaded() => FavoritesLoadedBody(
          kind: widget.kind,
          state: state,
          sort: _sort,
          onSortTap: _pickSort,
        ),
      },
    ),
  );
}
