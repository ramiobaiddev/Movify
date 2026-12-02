import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/cubits/login_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/login_state.dart';
import 'package:movify/features/onboarding/presentation/core/finish_onboarding.dart';
import 'package:movify/features/onboarding/presentation/widgets/welcome_background.dart';
import 'package:movify/features/onboarding/presentation/widgets/welcome_content.dart';
import 'package:movify/shared/presentation/utils/show_snack_bar.dart';

/// First screen of a fresh install: the poster waterfall, then Get started or
/// Sign in with Google. Needs a [LoginCubit] above it.
class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.colors.surfacePrimary,
    body: BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.runtimeType != current.runtimeType,
      listener: (context, state) {
        if (state is LoginSuccess) {
          finishOnboarding(context, signedIn: true);
        }
        if (state is LoginFailure) {
          showSnackBar(
            context,
            color: context.colors.surfaceError,
            text: state.message,
          );
        }
      },
      child: const Stack(
        fit: StackFit.expand,
        children: [
          WelcomeBackground(),
          Align(alignment: Alignment.bottomCenter, child: WelcomeContent()),
        ],
      ),
    ),
  );
}
