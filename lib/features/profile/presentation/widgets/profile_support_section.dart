import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/constant.dart';
import 'package:movify/core/analytics/share_link.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/services/app_review_service.dart';
import 'package:movify/core/whats_new/whats_new_sheet.dart';
import 'package:movify/features/profile/presentation/widgets/profile_section.dart';
import 'package:movify/features/profile/presentation/widgets/profile_setting_tile.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// Support and legal section containing rate, share, feedback, and privacy tiles.
class ProfileSupportSection extends StatelessWidget {
  const ProfileSupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    return ProfileSection(
      title: l10n.supportLegal,
      children: [
        ProfileSettingTile(
          icon: Icons.star_outline_rounded,
          title: l10n.rateMovify,
          onTap: () => getIt<AppReviewService>().openStoreListing(),
        ),
        ProfileSettingTile(
          icon: Icons.share_outlined,
          title: l10n.share,
          onTap: () => shareLink(
            text: Constants.appLinlk,
            contentType: 'app',
            itemId: 'movify',
          ),
        ),
        ProfileSettingTile(
          icon: Icons.chat_bubble_outline_rounded,
          title: l10n.sendFeedback,
          onTap: () async {
            final uri = Uri.parse('mailto:${Constants.supportEmail}');
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
            }
          },
        ),
        ProfileSettingTile(
          icon: Icons.auto_awesome_outlined,
          title: l10n.whatsNewMenuTitle,
          onTap: () => showWhatsNewSheet(context),
        ),
        ProfileSettingTile(
          icon: Icons.info_outline_rounded,
          title: l10n.about,
          trailing: Icon(
            Icons.arrow_forward_ios_rounded,
            color: colors.iconSecondary,
            size: 18,
          ),
          onTap: () {
            context.pushNamed(RouteName.aboutview);
          },
        ),
      ],
    );
  }
}
