import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../shared/theme/app_theme.dart';
import '../config/app_providers.dart';
import '../locale/app_locale_controller.dart';
import '../locale/app_locale_resolver.dart';
import '../router/app_router.dart';

class HiddenCornersApp extends ConsumerWidget {
  const HiddenCornersApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flavorConfig = ref.watch(appFlavorConfigProvider);
    final router = ref.watch(appRouterProvider);
    final localeState = ref.watch(appLocaleControllerProvider);
    final locale = localeState.maybeWhen(
      data: (resolvedLocale) => resolvedLocale,
      orElse: () => AppLocaleResolver.resolveFromDevice(
        WidgetsBinding.instance.platformDispatcher.locale,
      ),
    );

    return MaterialApp.router(
      title: flavorConfig.appName,
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: router,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        final savedLocale = localeState.maybeWhen(
          data: (resolvedLocale) => resolvedLocale,
          orElse: () => null,
        );
        if (savedLocale != null) {
          return savedLocale;
        }

        return AppLocaleResolver.resolveFromDevice(deviceLocale);
      },
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
