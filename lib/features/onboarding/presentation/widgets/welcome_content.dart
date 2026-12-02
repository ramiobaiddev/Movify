import 'package:flutter/material.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:movify/features/onboarding/presentation/core/finish_onboarding.dart';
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
      padding: const EdgeInsets.fromLTRB(
        Space.x2xl,
        0,
        Space.x2xl,
        Space.x3xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Space.md,
        children: [
          Entrance(child: Image.asset(Assets.iconsAppIconForeground, height: 96)),
          Entrance(
            index: 1,
            child: Text(
              'Find what to watch and never miss a release',
              style: text.headlineLarge?.copyWith(color: colors.textPrimary),
            ),
          ),
          Entrance(
            index: 2,
            child: Text(
              'Trending movies and series, plus a reminder the day they come '
              'out.',
              style: text.bodyLarge?.copyWith(color: colors.textContrast),
            ),
          ),
          const SizedBox.shrink(),
          Entrance(
            index: 3,
            child: AppButton(
              label: 'Get started',
              onPressed: () => finishOnboarding(context, signedIn: false),
            ),
          ),
          const Entrance(
            index: 4,
            child: GoogleSignInButton(label: 'Sign in with Google'),
          ),
          const Center(child: TermsFooter()),
        ],
      ),
    );
  }
}
