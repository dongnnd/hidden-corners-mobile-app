import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/application/auth_session_controller.dart';
import '../../features/onboarding/application/onboarding_controller.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authSessionControllerProvider);
  final onboardingState = ref.watch(onboardingControllerProvider);

  return GoRouter(
    routes: $appRoutes,
    redirect: (context, state) {
      final isAtSplash = state.matchedLocation == const SplashRoute().location;
      final isAtOnboarding =
          state.matchedLocation == const OnboardingRoute().location;
      final isAtLogin = state.matchedLocation == const LoginRoute().location;
      final isAtHome = state.matchedLocation == const HomeRoute().location;
      final hasSession = authState.asData?.value != null;

      if (authState.isLoading || onboardingState.isLoading) {
        return isAtSplash ? null : const SplashRoute().location;
      }

      final hasCompletedOnboarding = onboardingState.asData?.value ?? false;
      if (!hasCompletedOnboarding) {
        return isAtOnboarding ? null : const OnboardingRoute().location;
      }

      // After onboarding, enter the home shell. Login remains available when needed.
      if (isAtSplash || isAtOnboarding) {
        return const HomeRoute().location;
      }

      if (isAtLogin && hasSession) {
        return const HomeRoute().location;
      }

      if (isAtHome || isAtLogin) {
        return null;
      }

      return null;
    },
  );
});
