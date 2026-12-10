import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/discover/presentation/models/discover_genre.dart';

/// Category tile for a single [GenreOption] with a subtle tonal gradient and
/// tilted watermark icon in the bottom-right corner.
class GenreCard extends StatelessWidget {
  const GenreCard({super.key, required this.genre, required this.onTap});

  final GenreOption genre;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    final label = genre.localizedName(context);

    return Semantics(
      button: true,
      label: label,
      child: PressFeedback(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: HairlineFrame(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.surfaceProfileRow,
                  colors.primaryDefault.withValues(alpha: isLight ? 0.10 : 0.16),
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -Space.sm,
                  bottom: -Space.sm,
                  child: Transform.rotate(
                    angle: -0.22,
                    child: Icon(
                      genre.icon,
                      size: 72,
                      color: colors.primaryDefault.withValues(
                        alpha: isLight ? 0.16 : 0.20,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(Space.lg),
                  child: Text(
                    label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: colors.textPrimary),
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
