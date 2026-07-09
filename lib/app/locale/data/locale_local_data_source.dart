import 'dart:ui';

import '../../../core/storage/preferences_service.dart';
import '../../../core/storage/storage_keys.dart';
import '../app_locale_resolver.dart';

class LocaleLocalDataSource {
  LocaleLocalDataSource(this._preferencesService);

  final PreferencesService _preferencesService;

  Future<Locale?> readSavedLocale() async {
    final languageCode = await _preferencesService.getString(
      StorageKeys.appLocale,
    );
    return AppLocaleResolver.fromLanguageCode(languageCode);
  }

  Future<void> writeLocale(Locale locale) {
    return _preferencesService.setString(
      StorageKeys.appLocale,
      locale.languageCode,
    );
  }
}
