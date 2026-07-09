import 'dart:ui';

import 'package:english_quotes_mobile_app/app/locale/app_locale_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppLocaleResolver', () {
    test('uses Vietnamese when device region is Vietnam', () {
      const deviceLocale = Locale('en', 'VN');

      expect(
        AppLocaleResolver.resolveFromDevice(deviceLocale),
        AppLocaleResolver.vietnamese,
      );
    });

    test('uses English when device region is not Vietnam', () {
      const deviceLocale = Locale('vi', 'US');

      expect(
        AppLocaleResolver.resolveFromDevice(deviceLocale),
        AppLocaleResolver.english,
      );
    });

    test('uses English when device locale is missing', () {
      expect(
        AppLocaleResolver.resolveFromDevice(null),
        AppLocaleResolver.english,
      );
    });

    test('maps stored language codes', () {
      expect(
        AppLocaleResolver.fromLanguageCode('vi'),
        AppLocaleResolver.vietnamese,
      );
      expect(
        AppLocaleResolver.fromLanguageCode('en'),
        AppLocaleResolver.english,
      );
      expect(AppLocaleResolver.fromLanguageCode('fr'), isNull);
    });
  });
}
