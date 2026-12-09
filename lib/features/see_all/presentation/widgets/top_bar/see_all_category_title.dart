import 'package:material_ui/material_ui.dart';

/// Category title in See All top bar.
class SeeAllCategoryTitle extends StatelessWidget {
  const SeeAllCategoryTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: textTheme.labelLarge,
    );
  }
}
