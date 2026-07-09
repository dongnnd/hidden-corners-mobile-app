import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/models/onboarding_slide.dart';

extension OnboardingSlideCopy on OnboardingSlideKind {
  String title(AppLocalizations l10n) {
    return switch (this) {
      OnboardingSlideKind.explore => l10n.onboardingExploreTitle,
      OnboardingSlideKind.modes => l10n.onboardingModesTitle,
      OnboardingSlideKind.collect => l10n.onboardingCollectTitle,
    };
  }

  String body(AppLocalizations l10n) {
    return switch (this) {
      OnboardingSlideKind.explore => l10n.onboardingExploreBody,
      OnboardingSlideKind.modes => l10n.onboardingModesBody,
      OnboardingSlideKind.collect => l10n.onboardingCollectBody,
    };
  }

  String primaryActionLabel(AppLocalizations l10n) {
    return switch (this) {
      OnboardingSlideKind.collect => l10n.onboardingStartPlaying,
      OnboardingSlideKind.explore || OnboardingSlideKind.modes => l10n.onboardingNext,
    };
  }

  bool get showsArrowOnPrimaryAction => true;
}
