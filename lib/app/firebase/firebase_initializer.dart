import 'package:firebase_core/firebase_core.dart';

import '../config/app_flavor_config.dart';

class FirebaseInitializer {
  const FirebaseInitializer();

  Future<void> initialize(AppFlavorConfig flavorConfig) async {
    if (!flavorConfig.enableFirebase) {
      return;
    }

    final options = flavorConfig.firebaseOptions;
    if (options == null || Firebase.apps.isNotEmpty) {
      return;
    }

    await Firebase.initializeApp(options: options);
  }
}
