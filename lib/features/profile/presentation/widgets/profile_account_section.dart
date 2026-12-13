import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/session_state.dart';
import 'package:movify/features/profile/presentation/widgets/delete_account_sheet.dart';
import 'package:movify/features/profile/presentation/widgets/profile_section.dart';
import 'package:movify/features/profile/presentation/widgets/profile_setting_tile.dart';
import 'package:movify/features/profile/presentation/widgets/sign_out_sheet.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/utils/show_snack_bar.dart';

/// Account section managing sign-out and account deletion bottom sheets for authenticated users or sign-in for guests.
class ProfileAccountSection extends StatelessWidget {
  const ProfileAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;

    return BlocBuilder<SessionCubit, SessionState>(
      builder: (context, sessionState) {
        final isGuest = sessionState is! SessionAuthenticated;
        final duration = Motion.resolve(context, Motion.short);

        return AnimatedSize(
          duration: duration,
          curve: Motion.standard,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: duration,
            switchInCurve: Motion.enter,
            switchOutCurve: Motion.exit,
            child: ProfileSection(
              key: ValueKey(isGuest),
              title: l10n.profileAccount,
              children: [
                if (!isGuest) ...[
                  ProfileSettingTile(
                    icon: Icons.logout_rounded,
                    title: l10n.authLogout,
                    onTap: () {
                      SignOutSheet.show(
                        context,
                        onConfirmSignOut: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          final textTheme = Theme.of(context).textTheme;
                          await context.read<SessionCubit>().signOut();
                          showSnackBarOn(
                            messenger,
                            colors: colors,
                            textTheme: textTheme,
                            icon: Icons.logout_rounded,
                            text: l10n.logoutSuccessfully,
                          );
                        },
                      );
                    },
                  ),
                  ProfileSettingTile(
                    icon: Icons.delete_forever_rounded,
                    title: l10n.deleteAccount,

                    onTap: () {
                      DeleteAccountSheet.show(
                        context,
                        onConfirmDelete: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          final textTheme = Theme.of(context).textTheme;
                          final error = await context
                              .read<SessionCubit>()
                              .deleteAccount();
                          showSnackBarOn(
                            messenger,
                            colors: colors,
                            textTheme: textTheme,
                            tone: error == null
                                ? AppSnackBarTone.success
                                : AppSnackBarTone.error,
                            text: error ?? l10n.accountDeleted,
                          );
                        },
                      );
                    },
                  ),
                ] else
                  ProfileSettingTile(
                    icon: Icons.login_rounded,
                    title: l10n.authLogin,
                    onTap: () {
                      context.pushNamed(RouteName.login);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
