import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/domain/use_cases/no_params.dart';
import 'package:movify/features/whats_new/data/whats_new_store.dart';
import 'package:movify/features/settings/domain/use_cases/get_is_first_time_use_case.dart';
import 'package:movify/features/settings/domain/use_cases/set_is_first_time_use_case.dart';
import 'package:movify/features/settings/presentation/cubits/settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final GetIsFirstTimeUseCase getIsFirstTimeUseCase;
  final SetIsFirstTimeUseCase setIsFirstTimeUseCase;

  /// With [appVersion], a fresh install records its version when onboarding
  /// ends, so it is not shown "What's new" for the version it started on.
  final WhatsNewStore? whatsNewStore;
  final String? appVersion;

  SettingsCubit({
    required this.getIsFirstTimeUseCase,
    required this.setIsFirstTimeUseCase,
    this.whatsNewStore,
    this.appVersion,
  }) : super(SettingsUnknown());

  Future<void> checkSettings() async {
    final result = await getIsFirstTimeUseCase(NoParams());
    result.fold(
      (failure) => emit(const SettingsLoaded(isFirstTime: true)),
      (isFirstTime) => emit(SettingsLoaded(isFirstTime: isFirstTime)),
    );
  }

  Future<void> completeOnboarding() async {
    await setIsFirstTimeUseCase(false);
    final version = appVersion;
    if (version != null) {
      await whatsNewStore?.markSeen(version);
    }
    emit(const SettingsLoaded(isFirstTime: false));
  }
}
