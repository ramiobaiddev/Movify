import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Full-width pill button (Figma "button"): filled in the brand colour, or
/// [tonal] for a secondary action. While [loading] it shows a spinner and
/// ignores taps.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.tonal = false,
    this.loading = false,
  });

  final String label;
  final VoidCallback onPressed;
  final Widget? leading;
  final bool tonal;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      label: label,
      child: PressFeedback(
        onTap: loading ? null : onPressed,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: tonal ? colors.surfaceContainerTonal : colors.buttonPrimary,
            borderRadius: BorderRadius.circular(Radii.full),
          ),
          child: SizedBox(
            height: 48,
            width: double.infinity,
            child: Center(
              child: AnimatedSwitcher(
                duration: Motion.resolve(context, Motion.short),
                child: loading
                    ? SizedBox.square(
                        key: const ValueKey('loading'),
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colors.textPrimary,
                        ),
                      )
                    : Row(
                        key: const ValueKey('label'),
                        mainAxisSize: MainAxisSize.min,
                        spacing: Space.md,
                        children: [
                          ?leading,
                          Text(
                            label,
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: tonal
                                      ? colors.textPrimary
                                      : colors.textOnImage,
                                ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
