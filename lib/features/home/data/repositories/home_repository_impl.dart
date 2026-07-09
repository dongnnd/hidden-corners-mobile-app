import '../../domain/models/home_dashboard.dart';
import '../../domain/repositories/home_repository.dart';
import '../mock/home_mock_data.dart';

class HomeRepositoryImpl implements HomeRepository {
  @override
  Future<HomeDashboard> fetchDashboard() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return HomeMockData.dashboard;
  }
}
