import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';

class CollapsedTitle extends StatelessWidget {
  const CollapsedTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final settings = context
        .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
    final collapsed =
        settings != null &&
        settings.currentExtent <= settings.minExtent + kToolbarHeight * 0.4;

    return AnimatedOpacity(
      opacity: collapsed ? 1 : 0,
      duration: const Duration(milliseconds: 150),
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(color: context.colors.textPrimary),
      ),
    );
  }
}
