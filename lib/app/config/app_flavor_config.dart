import 'package:firebase_core/firebase_core.dart';

import '../firebase/firebase_options_development.dart';
import '../firebase/firebase_options_production.dart';
import '../firebase/firebase_options_staging.dart';
import 'app_flavor.dart';

class AppFlavorConfig {
  const AppFlavorConfig({
    required this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.imageBaseUrl,
    required this.enableLogging,
    required this.enableFirebase,
    required this.firebaseOptions,
  });

  factory AppFlavorConfig.development() {
    return AppFlavorConfig(
      flavor: AppFlavor.development,
      appName: 'Hidden Corners Dev',
      apiBaseUrl: 'https://dev.api.hiddencorners.game',
      imageBaseUrl: 'https://dev.cdn.hiddencorners.game',
      enableLogging: true,
      enableFirebase: false,
      firebaseOptions: DefaultFirebaseOptionsDevelopment.currentPlatform,
    );
  }

  factory AppFlavorConfig.staging() {
    return AppFlavorConfig(
      flavor: AppFlavor.staging,
      appName: 'Hidden Corners Staging',
      apiBaseUrl: 'https://staging.api.hiddencorners.game',
      imageBaseUrl: 'https://staging.cdn.hiddencorners.game',
      enableLogging: true,
      enableFirebase: false,
      firebaseOptions: DefaultFirebaseOptionsStaging.currentPlatform,
    );
  }

  factory AppFlavorConfig.production() {
    return AppFlavorConfig(
      flavor: AppFlavor.production,
      appName: 'Hidden Corners',
      apiBaseUrl: 'https://api.hiddencorners.game',
      imageBaseUrl: 'https://cdn.hiddencorners.game',
      enableLogging: false,
      enableFirebase: false,
      firebaseOptions: DefaultFirebaseOptionsProduction.currentPlatform,
    );
  }

  final AppFlavor flavor;
  final String appName;
  final String apiBaseUrl;
  final String imageBaseUrl;
  final bool enableLogging;
  final bool enableFirebase;
  final FirebaseOptions? firebaseOptions;
}
