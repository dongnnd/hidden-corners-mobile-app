import 'dart:ui';

/// Resolves the app locale from the device region and supported languages.
abstract final class AppLocaleResolver {
  static const Locale english = Locale('en');
  static const Locale vietnamese = Locale('vi');

  static const supportedLocales = <Locale>[english, vietnamese];

  /// Vietnam region defaults to Vietnamese; every other region defaults to English.
  static Locale resolveFromDevice(Locale? deviceLocale) {
    if (deviceLocale?.countryCode?.toUpperCase() == 'VN') {
      return vietnamese;
    }

    return english;
  }

  static Locale? fromLanguageCode(String? languageCode) {
    return switch (languageCode) {
      'vi' => vietnamese,
      'en' => english,
      _ => null,
    };
  }
}
