import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/profile/presentation/widgets/profile_appearance_tile.dart';
import 'package:movify/features/profile/presentation/widgets/profile_language_tile.dart';
import 'package:movify/features/profile/presentation/widgets/profile_section.dart';
import 'package:movify/features/profile/presentation/widgets/profile_setting_tile.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Preferences section containing notifications, appearance, and language settings.
class ProfilePreferencesSection extends StatelessWidget {
  const ProfilePreferencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    return ProfileSection(
      title: l10n.preferences,
      children: [
        ProfileSettingTile(
          icon: Icons.notifications,
          title: l10n.notifications,
          onTap: () => context.pushNamed(RouteName.notificationsSettings),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: colors.iconSecondary,
          ),
        ),
        const ProfileAppearanceTile(),
        const ProfileLanguageTile(),
      ],
    );
  }
}
