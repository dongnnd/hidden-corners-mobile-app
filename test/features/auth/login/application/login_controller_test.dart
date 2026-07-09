import 'package:english_quotes_mobile_app/core/errors/app_error.dart';
import 'package:english_quotes_mobile_app/features/auth/application/auth_providers.dart';
import 'package:english_quotes_mobile_app/features/auth/application/auth_session_controller.dart';
import 'package:english_quotes_mobile_app/features/auth/domain/models/auth_session.dart';
import 'package:english_quotes_mobile_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:english_quotes_mobile_app/features/auth/login/application/login_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoginController', () {
    test('shows validation when email and password are invalid', () async {
      final container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
        ],
      );
      addTearDown(container.dispose);

      await container.read(loginControllerProvider.notifier).submit();

      final state = container.read(loginControllerProvider);
      expect(state.showValidationMessages, isTrue);
      expect(state.isSubmitting, isFalse);
      expect(state.submitError, isNull);
    });

    test('signs in successfully with demo credentials', () async {
      final container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(loginControllerProvider.notifier);
      notifier.updateEmail('demo@hiddencorners.game');
      notifier.updatePassword('password123');

      await notifier.submit();

      final state = container.read(loginControllerProvider);
      final session = container
          .read(authSessionControllerProvider)
          .asData
          ?.value;

      expect(state.isSubmitting, isFalse);
      expect(state.submitError, isNull);
      expect(session?.email, 'demo@hiddencorners.game');
    });

    test('stores an unauthorized error when credentials are wrong', () async {
      final container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(loginControllerProvider.notifier);
      notifier.updateEmail('demo@hiddencorners.game');
      notifier.updatePassword('wrong-pass');

      await notifier.submit();

      final state = container.read(loginControllerProvider);
      expect(state.submitError, isA<UnauthorizedAppError>());
    });
  });
}

class _FakeAuthRepository implements AuthRepository {
  AuthSession? _session;

  @override
  Future<AuthSession?> readSession() async => _session;

  @override
  Future<AuthSession> signIn({
    required String email,
    required String password,
  }) async {
    if (email == 'demo@hiddencorners.game' && password == 'password123') {
      _session = AuthSession(
        userId: 'demo-user',
        displayName: 'Cozy Explorer',
        email: email,
        accessToken: 'demo-access-token',
        refreshToken: 'demo-refresh-token',
      );
      return _session!;
    }

    throw const AppError.unauthorized();
  }

  @override
  Future<void> signOut() async {
    _session = null;
  }
}
