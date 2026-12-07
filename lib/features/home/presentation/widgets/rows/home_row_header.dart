import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/home/presentation/widgets/rows/kind_chip.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

/// Title + forward caret on the left (taps to See all); optional Movies/Series chip on the right.
class HomeRowHeader extends StatelessWidget {
  const HomeRowHeader({
    super.key,
    required this.title,
    this.kindLabel,
    this.onKindTap,
    this.onSeeAll,
  });

  final String title;

  /// Current kind label; shows the chip when [onKindTap] is also set.
  final String? kindLabel;
  final VoidCallback? onKindTap;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: Space.lg,
      vertical: Space.md,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: SectionTitle(
            title,
            onTap: onSeeAll,
            style: Theme.of(context).textTheme.headlineSmall,
            semanticLabel: '$title ${AppLocalizations.of(context)!.seeAll}',
          ),
        ),
        if (kindLabel != null && onKindTap != null) ...[
          const SizedBox(width: Space.md),
          KindChip(label: kindLabel!, onTap: onKindTap!),
        ],
      ],
    ),
  );
}
