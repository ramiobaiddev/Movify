import 'package:movify/core/analytics/app_analytics.dart';
import 'package:movify/core/notification/settings/domain/repos/notification_settings_repo.dart';
import 'package:movify/core/notification/settings/domain/usecases/check_notification_permanently_denied_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/get_notification_status_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/open_notification_settings_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/request_notification_permission_usecase.dart';
import 'package:movify/features/reminders/data/notification_prompt_store.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';

class FakeSettingsRepo implements NotificationSettingsRepo {
  FakeSettingsRepo({this.granted = true, this.permanentlyDenied = false});

  bool granted;
  bool permanentlyDenied;
  bool canGrant = false;
  int opened = 0;

  @override
  Future<bool> checkPermissionStatus() async => granted;

  @override
  Future<bool> requestPermission() async {
    granted = canGrant;

    return granted;
  }

  @override
  Future<bool> checkIsPermanentlyDenied() async => permanentlyDenied;

  @override
  Future<void> openDeviceSettings() async => opened++;
}

class MemoryPromptStore implements NotificationPromptStore {
  DateTime? at;

  @override
  Future<DateTime?> lastPrompted() async => at;

  @override
  Future<void> markPrompted(DateTime value) async => at = value;
}

NotificationAccessCubit accessCubit({
  bool granted = true,
  FakeSettingsRepo? repo,
  MemoryPromptStore? store,
  DateTime Function()? clock,
  AppAnalytics? analytics,
}) {
  final settings = repo ?? FakeSettingsRepo(granted: granted);

  return NotificationAccessCubit(
    getStatus: GetNotificationStatusUseCase(settings),
    requestPermission: RequestNotificationPermissionUseCase(settings),
    openSettings: OpenNotificationSettingsUseCase(settings),
    checkPermanentlyDenied: CheckNotificationPermanentlyDeniedUseCase(settings),
    promptStore: store ?? MemoryPromptStore(),
    clock: clock,
    analytics: analytics,
  );
}
