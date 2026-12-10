import 'package:material_ui/material_ui.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/collapsed_slot.dart';

class CollapsedTitle extends StatelessWidget {
  const CollapsedTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => CollapsedSlot(
    child: Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.titleMedium,
    ),
  );
}

/// Fades [child] in only when the enclosing [SliverAppBar] is collapsed/pinned.
