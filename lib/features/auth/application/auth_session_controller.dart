import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/models/auth_session.dart';
import 'auth_providers.dart';

part 'auth_session_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthSessionController extends _$AuthSessionController {
  @override
  Future<AuthSession?> build() async {
    try {
      return await ref.read(authRepositoryProvider).readSession();
    } catch (_) {
      return null;
    }
  }

  Future<void> setSession(AuthSession session) async {
    state = AsyncData(session);
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const AsyncData(null);
  }
}
