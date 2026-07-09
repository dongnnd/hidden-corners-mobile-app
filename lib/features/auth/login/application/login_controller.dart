import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_error.dart';
import '../../../auth/application/auth_providers.dart';
import '../../../auth/application/auth_session_controller.dart';
import 'login_state.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  LoginState build() {
    return const LoginState();
  }

  void updateEmail(String value) {
    state = state.copyWith(email: value, submitError: null);
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value, submitError: null);
  }

  Future<void> submit() async {
    if (!state.isEmailValid || !state.isPasswordValid) {
      state = state.copyWith(showValidationMessages: true, submitError: null);
      return;
    }

    state = state.copyWith(
      isSubmitting: true,
      showValidationMessages: true,
      submitError: null,
    );

    try {
      final session = await ref
          .read(authRepositoryProvider)
          .signIn(email: state.email.trim(), password: state.password);
      await ref
          .read(authSessionControllerProvider.notifier)
          .setSession(session);
      state = state.copyWith(isSubmitting: false, submitError: null);
    } on AppError catch (error) {
      state = state.copyWith(isSubmitting: false, submitError: error);
    } catch (error) {
      state = state.copyWith(
        isSubmitting: false,
        submitError: AppError.unknown(message: error.toString()),
      );
    }
  }
}
