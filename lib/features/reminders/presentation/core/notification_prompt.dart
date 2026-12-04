import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/features/reminders/presentation/widgets/notification_permission_sheet.dart';

/// Offers to turn notifications on when they are off. Pass [force] for
/// something the user asked for (tapping Remind me, or "Turn on"); without it,
/// the sheet stays away for a week after the user said "Not now".
Future<void> promptForNotifications(
  BuildContext context, {
  bool force = false,
}) async {
  final access = context.read<NotificationAccessCubit>();
  if (!await access.shouldPrompt(force: force) || !context.mounted) {
    return;
  }
  await NotificationPermissionSheet.show(context, access);
  access.dismissed();
}
