import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/preferences_service.dart';
import 'data/locale_local_data_source.dart';

final localeLocalDataSourceProvider = Provider<LocaleLocalDataSource>((ref) {
  return LocaleLocalDataSource(ref.watch(preferencesServiceProvider));
});
