import 'package:flutter/material.dart';
import 'package:movify/core/design_system/components/count_badge.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';

class NotificationSquircleButton extends StatelessWidget {
  const NotificationSquircleButton({
    super.key,
    required this.onTap,
    this.unreadCount = 0,
  });

  final VoidCallback? onTap;
  /// Shown as a number on the bell; nothing when 0.
  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.lg),
        child: Ink(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: colors.surfaceContainerTonal,
            borderRadius: BorderRadius.circular(Radii.lg),
            border: Border.all(
              color: colors.surfaceDivider.withValues(alpha: 0.5),
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.notifications_none_rounded,
                color: colors.iconPrimary,
                size: 24,
              ),
              if (unreadCount > 0)
                Positioned(
                  top: 4,
                  right: 4,
                  child: CountBadge(count: unreadCount),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
