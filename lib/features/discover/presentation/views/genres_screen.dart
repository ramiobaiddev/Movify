import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/discover/presentation/models/discover_genre.dart';
import 'package:movify/features/discover/presentation/models/discover_links.dart';
import 'package:movify/features/discover/presentation/widgets/genre_card.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

/// Every genre for one kind, opened from the arrow next to "Genres".
class GenresScreen extends StatefulWidget {
  const GenresScreen({super.key, required this.kind});

  final ContentType kind;

  @override
  State<GenresScreen> createState() => _GenresScreenState();
}

class _GenresScreenState extends State<GenresScreen> {
  /// Set after the first content frame so scrolling never replays entrances.
  bool _entered = false;

  @override
  Widget build(BuildContext context) {
    final genres = GenreOption.forKind(widget.kind);
    final columns = MediaQuery.widthOf(context) >= SizeConfig.tablet ? 3 : 2;
    if (!_entered) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _entered = true);
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SeeAllTopBar(
              title: AppLocalizations.of(context)!.genres,
              showResetButton: false,
              onBackTap: Navigator.of(context).maybePop,
            ),
            const SizedBox(height: Space.lg),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.only(
                  right: Space.lg,
                  left: Space.lg,
                  bottom: MediaQuery.paddingOf(context).bottom + Space.x3xl,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: Space.md,
                  mainAxisSpacing: Space.md,
                  childAspectRatio: 1.7,
                ),
                itemCount: genres.length,
                itemBuilder: (context, index) {
                  final genre = genres[index];

                  return Entrance(
                    index: index,
                    initialDelay: Motion.long,
                    animate: !_entered,
                    child: GenreCard(
                      genre: genre,
                      onTap: () => context.openGenre(
                        widget.kind,
                        genre.id,
                        genre.localizedName(context),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
