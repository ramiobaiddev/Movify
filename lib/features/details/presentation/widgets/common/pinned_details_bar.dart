import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/details/presentation/widgets/common/details_actions.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/pinned_bar_scroll.dart';

/// Back arrow and title on the left, heart / share / home on the right
/// (Figma "movie details app bar pinned").
class PinnedDetailsBar extends StatelessWidget {
  const PinnedDetailsBar({super.key, required this.title, required this.data});

  final String title;
  final DetailsNavigationData data;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(color: colors.surfaceProfileRow),
      child: Padding(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        child: SizedBox(
          height: PinnedBarScroll.toolbarHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.sm),
            child: Row(
              children: [
                Semantics(
                  button: true,
                  label: AppLocalizations.of(context)!.back,
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      onTap: () => Navigator.of(context).maybePop(),
                      borderRadius: BorderRadius.circular(Radii.full),
                      child: SizedBox.square(
                        dimension: 44,
                        child: Center(
                          child: ExcludeSemantics(
                            child: Icon(
                              Icons.arrow_back_ios_rounded,
                              size: 20,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: Space.xsm),
                Expanded(
                  child: GestureDetector(
                    onTap: () => PinnedBarScroll.scrollToTop(context),
                    behavior: HitTestBehavior.opaque,
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(color: colors.textPrimary),
                    ),
                  ),
                ),
                ...barActions(context, data),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
