import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'onboarding_providers.dart';

part 'onboarding_controller.g.dart';

@Riverpod(keepAlive: true)
class OnboardingController extends _$OnboardingController {
  @override
  Future<bool> build() async {
    return ref.read(onboardingRepositoryProvider).hasCompletedOnboarding();
  }

  Future<void> complete() async {
    await ref.read(onboardingRepositoryProvider).markOnboardingCompleted();
    state = const AsyncData(true);
  }
}
