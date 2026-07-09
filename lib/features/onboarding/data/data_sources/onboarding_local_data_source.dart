import '../../../../core/storage/preferences_service.dart';
import '../../../../core/storage/storage_keys.dart';

class OnboardingLocalDataSource {
  OnboardingLocalDataSource(this._preferencesService);

  final PreferencesService _preferencesService;

  Future<bool> readCompleted() async {
    return await _preferencesService.getBool(StorageKeys.onboardingCompleted) ??
        false;
  }

  Future<void> writeCompleted() {
    return _preferencesService.setBool(StorageKeys.onboardingCompleted, true);
  }
}
