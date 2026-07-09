import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/models/home_dashboard.dart';
import 'home_providers.dart';

part 'home_dashboard_controller.g.dart';

@riverpod
class HomeDashboardController extends _$HomeDashboardController {
  @override
  Future<HomeDashboard> build() {
    return ref.watch(homeRepositoryProvider).fetchDashboard();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(homeRepositoryProvider).fetchDashboard(),
    );
  }
}
