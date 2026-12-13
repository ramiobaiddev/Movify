import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/session_state.dart';
import 'package:movify/features/profile/presentation/widgets/profile_authenticated_user_card.dart';
import 'package:movify/features/profile/presentation/widgets/profile_guest_user_card.dart';

/// User profile header card displaying avatar, name, and email matching Figma `Frame 384`.
/// Dispatches cleanly between [ProfileAuthenticatedUserCard] and [ProfileGuestUserCard].
class ProfileUserCard extends StatelessWidget {
  const ProfileUserCard({super.key});

  @override
  Widget build(BuildContext context) {
    final duration = Motion.resolve(context, Motion.short);

    return BlocBuilder<SessionCubit, SessionState>(
      builder: (context, state) => AnimatedSize(
        duration: duration,
        curve: Motion.standard,
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(
          duration: duration,
          switchInCurve: Motion.enter,
          switchOutCurve: Motion.exit,
          child: switch (state) {
            SessionAuthenticated(:final user) => ProfileAuthenticatedUserCard(
              key: const ValueKey('authenticated'),
              user: user,
            ),
            _ => const ProfileGuestUserCard(key: ValueKey('guest')),
          },
        ),
      ),
    );
  }
}
