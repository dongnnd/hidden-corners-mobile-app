import 'package:flutter/material.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/theme/app_colors.dart';

class OnboardingBrandHeader extends StatelessWidget {
  const OnboardingBrandHeader({
    required this.onSkipPressed,
    super.key,
  });

  final VoidCallback onSkipPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.appName,
              style: theme.textTheme.displaySmall?.copyWith(
                color: AppColors.secondary,
                fontSize: 28,
                height: 1.1,
              ),
            ),
          ),
          TextButton(
            onPressed: onSkipPressed,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
            ),
            child: Text(
              l10n.onboardingSkip,
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
