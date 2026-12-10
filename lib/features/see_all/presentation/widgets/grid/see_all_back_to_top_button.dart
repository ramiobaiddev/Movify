import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Floating action button that smoothly scrolls [SeeAllViewBody] back to top.
class SeeAllBackToTopButton extends StatelessWidget {
  const SeeAllBackToTopButton({
    super.key,
    required this.visible,
    required this.onTap,
  });

  final bool visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final duration = Motion.resolve(context, Motion.short);
    final curve = visible ? Motion.enter : Motion.exit;

    return IgnorePointer(
      ignoring: !visible,
      child: ExcludeSemantics(
        excluding: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: duration,
          curve: curve,
          child: AnimatedScale(
            scale: visible ? 1 : 0.85,
            duration: duration,
            curve: curve,
            child: Semantics(
              button: true,
              label: AppLocalizations.of(context)!.back,
              child: Material(
                color: colors.surfaceGenreSelected,
                elevation: 4,
                borderRadius: BorderRadius.circular(Radii.full),
                child: InkWell(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    onTap();
                  },
                  borderRadius: BorderRadius.circular(Radii.full),
                  child: SizedBox.square(
                    dimension: 48,
                    child: Center(
                      child: Icon(
                        Icons.arrow_upward_rounded,
                        size: 22,
                        color: colors.textOnImage,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
