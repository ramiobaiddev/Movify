import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/errors/localized_error_message.dart';
import 'package:movify/core/utils/app_logger.dart';
import 'package:movify/features/auth/presentation/cubits/login_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/login_state.dart';
import 'package:movify/shared/presentation/utils/show_snack_bar.dart';

/// Listens to [LoginCubit] state transitions, logging and displaying errors on
/// [LoginFailure], and invoking [onSuccess] on [LoginSuccess].
class LoginListener extends StatelessWidget {
  const LoginListener({
    super.key,
    required this.onSuccess,
    required this.child,
  });

  final void Function(BuildContext context) onSuccess;
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocListener<LoginCubit, LoginState>(
    listenWhen: (previous, current) =>
        previous.runtimeType != current.runtimeType,
    listener: (context, state) {
      if (state is LoginSuccess) {
        onSuccess(context);
      } else if (state is LoginFailure) {
        AppLogger.log(state.message);
        showSnackBar(
          context,
          color: context.colors.surfaceError,
          text: localizedErrorMessage(context, state.message),
        );
      }
    },
    child: child,
  );
}
