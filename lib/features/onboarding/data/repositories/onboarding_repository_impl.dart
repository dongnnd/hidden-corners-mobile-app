import '../../domain/repositories/onboarding_repository.dart';
import '../data_sources/onboarding_local_data_source.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._localDataSource);

  final OnboardingLocalDataSource _localDataSource;

  @override
  Future<bool> hasCompletedOnboarding() {
    return _localDataSource.readCompleted();
  }

  @override
  Future<void> markOnboardingCompleted() {
    return _localDataSource.writeCompleted();
  }
}
