import 'package:flutter/material.dart';

/// A single highlight entry displayed in the "What's new" bottom sheet.
class WhatsNewItem {
  const WhatsNewItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}

/// Highlights for the current app release.
const List<WhatsNewItem> currentWhatsNewItems = [
  WhatsNewItem(
    icon: Icons.notifications_none_rounded,
    title: 'Notifications inbox',
    subtitle: 'Announcements and release reminders, with a count on the bell.',
  ),
  WhatsNewItem(
    icon: Icons.more_horiz_rounded,
    title: 'A bar that gets out of the way',
    subtitle: 'Wide at rest, compact while you scroll.',
  ),
  WhatsNewItem(
    icon: Icons.calendar_today_outlined,
    title: 'Reminders that show up',
    subtitle: 'Releases appear the moment a reminder fires.',
  ),
];
