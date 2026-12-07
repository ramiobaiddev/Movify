import 'package:material_ui/material_ui.dart';
import 'package:movify/l10n/app_localizations.dart';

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

/// Localized highlights for the current app release.
List<WhatsNewItem> localizedWhatsNewItems(AppLocalizations l10n) => [
  WhatsNewItem(
    icon: Icons.auto_awesome_rounded,
    title: l10n.whatsNewBarTitle,
    subtitle: l10n.whatsNewBarSubtitle,
  ),
  WhatsNewItem(
    icon: Icons.calendar_today_outlined,
    title: l10n.whatsNewRemindersTitle,
    subtitle: l10n.whatsNewRemindersSubtitle,
  ),
  WhatsNewItem(
    icon: Icons.notifications_none_rounded,
    title: l10n.whatsNewNotificationsTitle,
    subtitle: l10n.whatsNewNotificationsSubtitle,
  ),
];
