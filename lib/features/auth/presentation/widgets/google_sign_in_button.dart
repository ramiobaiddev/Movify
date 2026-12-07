import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/cubits/login_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/login_state.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Starts Google sign-in on the surrounding [LoginCubit] and shows a spinner
/// while it runs.
class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, this.label});

  final String? label;

  @override
  Widget build(BuildContext context) => BlocBuilder<LoginCubit, LoginState>(
    buildWhen: (previous, current) =>
        (previous is LoginLoading) != (current is LoginLoading),
    builder: (context, state) => AppButton(
      label: label ?? AppLocalizations.of(context)!.signWithGoogle,
      tonal: true,
      loading: state is LoginLoading,
      leading: SvgPicture.asset(Assets.iconsGoogle, height: 20, width: 20),
      onPressed: context.read<LoginCubit>().signInWithGoogle,
    ),
  );
}
