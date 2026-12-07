import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/announcement.dart';
import 'package:movify/l10n/app_localizations.dart';

/// One announcement: icon, title, text and the day it was posted.
class AnnouncementTile extends StatelessWidget {
  const AnnouncementTile({super.key, required this.announcement});

  final Announcement announcement;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.surfaceDivider)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: .circular(Radii.full),
              child: Image.asset(Assets.iconsAppIcon, width: 48, height: 48),
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(announcement.title, style: text.titleSmall),
                  const SizedBox(height: Space.xsm),
                  Text(
                    announcement.body,
                    style: text.bodySmall?.copyWith(color: colors.textContrast),
                  ),
                ],
              ),
            ),
            const SizedBox(width: Space.md),
            Text(
              DateFormat('d MMM', local.localeName).format(announcement.createdAt),
              style: text.labelSmall?.copyWith(color: colors.textContrast),
            ),
          ],
        ),
      ),
    );
  }
}
