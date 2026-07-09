import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../l10n/generated/app_localizations.dart';
import '../../../../../shared/ui/app_text_field.dart';
import '../../../../../shared/ui/primary_button.dart';
import '../../application/login_controller.dart';

class LoginForm extends ConsumerWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(loginControllerProvider);
    final controller = ref.read(loginControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: l10n.emailLabel,
          keyboardType: TextInputType.emailAddress,
          onChanged: controller.updateEmail,
          errorText: state.showValidationMessages && !state.isEmailValid
              ? l10n.invalidEmail
              : null,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: l10n.passwordLabel,
          obscureText: true,
          onChanged: controller.updatePassword,
          errorText: state.showValidationMessages && !state.isPasswordValid
              ? l10n.invalidPassword
              : null,
        ),
        if (state.submitError case final AppError error) ...[
          const SizedBox(height: 16),
          Text(
            _errorMessage(l10n, error),
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const SizedBox(height: 24),
        PrimaryButton(
          label: l10n.signIn,
          isLoading: state.isSubmitting,
          onPressed: controller.submit,
        ),
      ],
    );
  }

  String _errorMessage(AppLocalizations l10n, AppError error) {
    return switch (error) {
      UnauthorizedAppError(:final message) => message ?? l10n.unauthorizedError,
      NetworkAppError(:final message) => message ?? l10n.networkError,
      StorageAppError(:final message) => message ?? l10n.storageError,
      FirebaseAppError(:final message) => message ?? l10n.firebaseError,
      UnknownAppError(:final message) => message ?? l10n.unknownError,
    };
  }
}
