import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'app_locale_providers.dart';
import 'app_locale_resolver.dart';

part 'app_locale_controller.g.dart';

@Riverpod(keepAlive: true)
class AppLocaleController extends _$AppLocaleController {
  @override
  Future<Locale> build() async {
    final localDataSource = ref.read(localeLocalDataSourceProvider);
    final savedLocale = await localDataSource.readSavedLocale();
    if (savedLocale != null) {
      return savedLocale;
    }

    final deviceLocale = PlatformDispatcher.instance.locale;
    final resolvedLocale = AppLocaleResolver.resolveFromDevice(deviceLocale);
    await localDataSource.writeLocale(resolvedLocale);
    return resolvedLocale;
  }

  Future<void> setLocale(Locale locale) async {
    if (!AppLocaleResolver.supportedLocales.contains(locale)) {
      return;
    }

    await ref.read(localeLocalDataSourceProvider).writeLocale(locale);
    state = AsyncData(locale);
  }
}
