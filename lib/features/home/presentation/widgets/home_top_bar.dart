import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/app_icon.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/home/presentation/widgets/notification_squircle_button.dart';

/// Top bar matching Figma node 822:7652:
/// - "Movify" branding on the left (24px bold Montserrat)
/// - 48x48 squircle search and notification buttons on the right (node 811:7504)
class HomeTopBar extends StatelessWidget {
  const HomeTopBar({
    super.key,

    this.onNotificationTap,
    this.unreadCount = 0,
    this.ringTick = 0,
  });

  final VoidCallback? onNotificationTap;
  /// Unread notifications, shown as a number on the bell.
  final int unreadCount;

  /// Raise it to ring the bell once.
  final int ringTick;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: Space.lg,
      vertical: Space.md,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const AppIcon(size: 48),

        NotificationSquircleButton(
          onTap: onNotificationTap,
          unreadCount: unreadCount,
          ringTick: ringTick,
        ),
      ],
    ),
  );
}
