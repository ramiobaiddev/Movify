import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

/// A small round number for unread things. Shows nothing for 0, and `+9` for
/// anything above [maxShown].
class CountBadge extends StatelessWidget {
  const CountBadge({super.key, required this.count});

  /// The most that is shown as a number.
  static const maxShown = 9;

  final int count;

  /// `3`, or `+9` once [count] is above [maxShown].
  static String labelFor(int count) =>
      count > maxShown ? '+$maxShown' : '$count';

  @override
  Widget build(BuildContext context) {
    if (count <= 0) {
      return const SizedBox.shrink();
    }
    final colors = context.colors;

    return Container(
      constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
      padding: const EdgeInsets.symmetric(horizontal: Space.xsm),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surfaceError,
        borderRadius: BorderRadius.circular(Radii.full),
      ),
      child: Text(
        labelFor(count),
        maxLines: 1,
        softWrap: false,
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: colors.textOnImage),
      ),
    );
  }
}
