import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Full-screen blocking gate used for maintenance and force-update states.
class StatusGateScaffold extends StatelessWidget {
  const StatusGateScaffold({
    super.key,
    required this.icon,
    required this.badgeLabel,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.actionIcon,
    this.tonalAction = false,
  });

  final IconData icon;
  final String badgeLabel;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final Widget? actionIcon;
  final bool tonalAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.x2xl,
            vertical: Space.xl,
          ),
          child: Column(
            children: [
              const Spacer(),
              Entrance(child: _StatusHeroBadge(icon: icon)),
              const SizedBox(height: Space.xl),
              Entrance(
                index: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerTonal,
                    borderRadius: BorderRadius.circular(Radii.full),
                    border: Border.all(color: colors.surfaceDivider),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Space.md,
                      vertical: Space.xsm,
                    ),
                    child: Text(
                      badgeLabel,
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.primary300,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: Space.lg),
              Entrance(
                index: 2,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: textTheme.titleLarge?.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: Space.md),
              Entrance(
                index: 3,
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
              const Spacer(),
              Entrance(
                index: 4,
                child: AppButton(
                  label: actionLabel,
                  leading: actionIcon,
                  tonal: tonalAction,
                  onPressed: onAction,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusHeroBadge extends StatelessWidget {
  const _StatusHeroBadge({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 128,
          height: 128,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                colors.primaryDefault.withValues(alpha: 0.22),
                colors.primaryDefault.withValues(alpha: 0),
              ],
            ),
          ),
        ),
        HairlineFrame(
          borderRadius: Radii.xl,
          child: Container(
            width: 84,
            height: 84,
            color: colors.surfaceContainerTonal,
            alignment: Alignment.center,
            child: Icon(icon, size: 38, color: colors.primary300),
          ),
        ),
      ],
    );
  }
}
