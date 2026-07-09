import '../../../../core/errors/app_error.dart';

class LoginState {
  const LoginState({
    this.email = '',
    this.password = '',
    this.isSubmitting = false,
    this.showValidationMessages = false,
    this.submitError,
  });

  static const _unset = Object();

  final String email;
  final String password;
  final bool isSubmitting;
  final bool showValidationMessages;
  final AppError? submitError;

  bool get isEmailValid {
    final value = email.trim();
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
  }

  bool get isPasswordValid => password.trim().length >= 8;

  LoginState copyWith({
    String? email,
    String? password,
    bool? isSubmitting,
    bool? showValidationMessages,
    Object? submitError = _unset,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      showValidationMessages:
          showValidationMessages ?? this.showValidationMessages,
      submitError: identical(submitError, _unset)
          ? this.submitError
          : submitError as AppError?,
    );
  }
}
