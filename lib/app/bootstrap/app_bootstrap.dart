import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/preferences_service.dart';
import '../../core/storage/secure_storage_service.dart';
import '../config/app_flavor_config.dart';
import '../config/app_providers.dart';
import '../firebase/firebase_initializer.dart';
import 'hidden_corners_app.dart';

Future<void> bootstrap({required AppFlavorConfig flavorConfig}) async {
  WidgetsFlutterBinding.ensureInitialized();

  await const FirebaseInitializer().initialize(flavorConfig);

  runApp(
    ProviderScope(
      overrides: [
        appFlavorConfigProvider.overrideWithValue(flavorConfig),
        secureStorageServiceProvider.overrideWithValue(SecureStorageService()),
        preferencesServiceProvider.overrideWithValue(PreferencesService()),
      ],
      child: const HiddenCornersApp(),
    ),
  );
}
