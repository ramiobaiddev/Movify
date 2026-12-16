import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/extensions/launcher_helper.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Fallback overlay shown when a YouTube trailer fails to load or is blocked
/// from embedding, offering Retry and an external YouTube link.
class TrailerErrorOverlay extends StatelessWidget {
  const TrailerErrorOverlay({
    super.key,
    required this.youtubeKey,
    required this.isMini,
    required this.onRetry,
  });

  final String youtubeKey;
  final bool isMini;
  final VoidCallback onRetry;

  String get _youtubeUrl => 'https://www.youtube.com/watch?v=$youtubeKey';

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final retryLabel = l10n?.retry ?? 'Retry';
    final errorText = l10n?.somethingWentWrong ?? 'Something went wrong';

    if (isMini) {
      return ColoredBox(
        color: colors.surfacePrimary.withValues(alpha: 0.88),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              HeaderCircleAction(
                icon: Icons.refresh_rounded,
                label: retryLabel,
                onTap: onRetry,
              ),
              const SizedBox(width: Space.xsm),
              HeaderCircleAction(
                icon: Icons.open_in_new_rounded,
                label: 'YouTube',
                onTap: () => context.openUrl(_youtubeUrl),
              ),
            ],
          ),
        ),
      );
    }

    return ColoredBox(
      color: colors.surfacePrimary.withValues(alpha: 0.9),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 32,
                color: colors.textOnImage,
              ),
              const SizedBox(height: Space.sm),
              Text(
                errorText,
                style: textTheme.bodySmall?.copyWith(color: colors.textOnImage),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: Space.md),
              Wrap(
                spacing: Space.sm,
                runSpacing: Space.xsm,
                alignment: WrapAlignment.center,
                children: [
                  _TrailerErrorButton(
                    icon: Icons.refresh_rounded,
                    label: retryLabel,
                    backgroundColor: colors.surfaceBlurBackground,
                    foregroundColor: colors.textOnImage,
                    onTap: onRetry,
                  ),
                  _TrailerErrorButton(
                    icon: Icons.open_in_new_rounded,
                    label: 'YouTube',
                    backgroundColor: colors.primaryDefault,
                    foregroundColor: colors.textOnImage,
                    onTap: () => context.openUrl(_youtubeUrl),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrailerErrorButton extends StatelessWidget {
  const _TrailerErrorButton({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: PressFeedback(
      onTap: onTap,
      pressedOpacity: 0.7,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(Radii.full),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md,
            vertical: Space.xsm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: foregroundColor),
              const SizedBox(width: Space.xsm),
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(color: foregroundColor),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
