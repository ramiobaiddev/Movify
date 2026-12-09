import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/announcement.dart';

/// One announcement: icon, title, text and the day it was posted.
class AnnouncementTile extends StatelessWidget {
  const AnnouncementTile({super.key, required this.announcement});

  final Announcement announcement;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.surfaceDivider)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surfaceContainerTonal,
                borderRadius: BorderRadius.circular(Radii.sm),
              ),
              child: SizedBox.square(
                dimension: 48,
                child: Icon(Icons.campaign_outlined, color: colors.iconPrimary),
              ),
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
              DateFormat('d MMM').format(announcement.createdAt),
              style: text.labelSmall?.copyWith(color: colors.textContrast),
            ),
          ],
        ),
      ),
    );
  }
}
