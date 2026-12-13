import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/app_icon.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:movify/features/onboarding/presentation/core/finish_onboarding.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/terms_footer.dart';

/// Logo, what Movify is, and the two ways in (Figma "Welcome"). Needs a
/// [LoginCubit] above it for the Google button.
class WelcomeContent extends StatelessWidget {
  const WelcomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.x2xl, 0, Space.x2xl, Space.x3xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,

        spacing: Space.md,
        children: [
          const Entrance(child: AppIcon(size: 96)),
          Entrance(
            index: 1,
            child: Text(
              AppLocalizations.of(context)!.welcomeTagline,
              textAlign: TextAlign.center,
              style: text.titleLarge?.copyWith(color: colors.textPrimary),
            ),
          ),
          Entrance(
            index: 2,
            child: Text(
              AppLocalizations.of(context)!.welcomeDescription,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: colors.textContrast),
            ),
          ),
          const SizedBox.shrink(),
          Entrance(
            index: 3,
            child: AppButton(
              label: AppLocalizations.of(context)!.getStarted,
              onPressed: () => finishOnboarding(context, signedIn: false),
            ),
          ),
          Entrance(
            index: 4,
            child: GoogleSignInButton(label: AppLocalizations.of(context)!.signWithGoogle),
          ),
          const Entrance(index: 5, child: Center(child: TermsFooter())),
        ],
      ),
    );
  }
}
