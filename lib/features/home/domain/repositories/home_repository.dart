import '../models/home_dashboard.dart';

abstract interface class HomeRepository {
  Future<HomeDashboard> fetchDashboard();
}
