import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_flavor_config.dart';

final appFlavorConfigProvider = Provider<AppFlavorConfig>((ref) {
  throw UnimplementedError(
    'AppFlavorConfig must be overridden during bootstrap.',
  );
});
