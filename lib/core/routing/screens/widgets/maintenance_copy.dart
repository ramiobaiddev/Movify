import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/restocking_shelf_illustration.dart';

/// The picture, title and message of the Maintenance screen. Scrolls on its
/// own, so a long message or large text never pushes the button off screen.
class MaintenanceCopy extends StatelessWidget {
  const MaintenanceCopy({
    super.key,
    required this.title,
    required this.message,
    this.illustration = const RestockingShelfIllustration(),
  });

  final String title;
  final String message;
  final Widget illustration;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    // Fills the space so the text sits just above the button, and scrolls
    // only when the content is taller than the screen.
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Entrance(child: Center(child: illustration)),
                Padding(
                  padding: const EdgeInsets.only(top: Space.x2xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Entrance(
                        index: 1,
                        child: Text(
                          title,
                          style: textTheme.titleLarge?.copyWith(
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: Space.lg),
                      Entrance(
                        index: 2,
                        child: Text(
                          message,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.textContrast,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
