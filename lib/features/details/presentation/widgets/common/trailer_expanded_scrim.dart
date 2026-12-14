import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Dark backdrop shown behind the expanded trailer with floating Close / PiP
/// buttons and the video title below the 16:9 frame.
class TrailerExpandedScrim extends StatelessWidget {
  const TrailerExpandedScrim({
    super.key,
    required this.title,
    required this.titleTop,
    required this.onMinimize,
    required this.onClose,
  });

  final String title;
  final double titleTop;
  final VoidCallback onMinimize;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final closeLabel = l10n?.close ?? 'Close';
    final minimizeLabel = l10n?.minimizeTrailer ?? 'Minimize trailer';

    return GestureDetector(
      onTap: onMinimize,
      child: ColoredBox(
        color: colors.surfacePrimary.withValues(alpha: 0.92),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: Space.sm,
                left: Space.lg,
                child: HeaderCircleAction(
                  icon: Icons.close_rounded,
                  label: closeLabel,
                  onTap: onClose,
                ),
              ),
              Positioned(
                top: Space.sm,
                right: Space.lg,
                child: HeaderCircleAction(
                  icon: Icons.picture_in_picture_alt_rounded,
                  label: minimizeLabel,
                  onTap: onMinimize,
                ),
              ),
              Positioned(
                left: Space.lg,
                right: Space.lg,
                top: titleTop,
                child: Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge?.copyWith(color: colors.textPrimary),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
