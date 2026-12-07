import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/discover/presentation/widgets/custom_kind_tab.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Movies / Series switch: two equal tabs with a bar under the chosen one.
class KindTabs extends StatelessWidget {
  const KindTabs({super.key, required this.kind, required this.onChanged});

  final ContentType kind;
  final ValueChanged<ContentType> onChanged;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: CustomKindTab(
            label: local.movies,
            selected: kind == ContentType.movies,
            onTap: () => onChanged(ContentType.movies),
          ),
        ),
        const SizedBox(width: Space.sm),
        Expanded(
          child: CustomKindTab(
            label: local.series,
            selected: kind == ContentType.series,
            onTap: () => onChanged(ContentType.series),
          ),
        ),
      ],
    );
  }
}
