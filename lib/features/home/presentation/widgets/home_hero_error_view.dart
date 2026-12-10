import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Localized error fallback for [HomeHeroSection] with retry action.
class HomeHeroErrorView extends StatelessWidget {
  const HomeHeroErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: Space.xl,
        horizontal: Space.lg,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.refresh_rounded, color: colors.iconSecondary, size: 36),
            const SizedBox(height: Space.sm),
            Text(
              l10n.errorSomethingWentWrong,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: colors.textContrast),
            ),
            const SizedBox(height: Space.sm),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                minimumSize: const Size(44, 44),
              ),
              child: Text(
                l10n.retry,
                style: textTheme.labelLarge?.copyWith(
                  color: colors.primaryDefault,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
