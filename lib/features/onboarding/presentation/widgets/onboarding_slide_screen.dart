import 'package:flutter/material.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../domain/models/onboarding_slide.dart';
import 'onboarding_brand_header.dart';
import 'onboarding_collect_illustration.dart';
import 'onboarding_explore_illustration.dart';
import 'onboarding_modes_illustration.dart';
import 'onboarding_progress_dots.dart';
import 'onboarding_slide_copy.dart';
import 'onboarding_tactile_button.dart';

class OnboardingSlideScreen extends StatelessWidget {
  const OnboardingSlideScreen({
    required this.slide,
    required this.onPrimaryAction,
    required this.onSkip,
    super.key,
  });

  final OnboardingSlide slide;
  final VoidCallback onPrimaryAction;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final kind = slide.kind;

    return RepaintBoundary(
      child: Column(
        children: [
          _TopSection(slide: slide, onSkip: onSkip),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  if (kind == OnboardingSlideKind.modes) ...[
                    const SizedBox(height: 8),
                    const OnboardingModesIllustration(),
                    const Spacer(),
                  ] else
                    Expanded(
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: SizedBox(
                          width: double.infinity,
                          child: _IllustrationForSlide(kind: kind),
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                  Text(
                    kind.title(l10n),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: kind == OnboardingSlideKind.modes
                          ? AppColors.secondary
                          : AppColors.onSurface,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: Text(
                      kind.body(l10n),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          _BottomSection(
            slide: slide,
            primaryActionLabel: kind.primaryActionLabel(l10n),
            showArrowOnPrimaryAction: kind.showsArrowOnPrimaryAction,
            skipLabel: l10n.onboardingSkip,
            onPrimaryAction: onPrimaryAction,
            onSkip: onSkip,
          ),
        ],
      ),
    );
  }
}

class _TopSection extends StatelessWidget {
  const _TopSection({required this.slide, required this.onSkip});

  final OnboardingSlide slide;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return switch (slide.kind) {
      OnboardingSlideKind.explore => OnboardingBrandHeader(onSkipPressed: onSkip),
      OnboardingSlideKind.collect => const SizedBox(height: 8),
      OnboardingSlideKind.modes => const SizedBox(height: 24),
    };
  }
}

class _BottomSection extends StatelessWidget {
  const _BottomSection({
    required this.slide,
    required this.primaryActionLabel,
    required this.showArrowOnPrimaryAction,
    required this.skipLabel,
    required this.onPrimaryAction,
    required this.onSkip,
  });

  final OnboardingSlide slide;
  final String primaryActionLabel;
  final bool showArrowOnPrimaryAction;
  final String skipLabel;
  final VoidCallback onPrimaryAction;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inactiveDotColor = slide.kind == OnboardingSlideKind.collect
        ? AppColors.outlineVariant
        : AppColors.surfaceVariant;

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            AppColors.background,
            AppColors.background,
            Color(0x00FDF8F7),
          ],
          stops: [0.0, 0.65, 1.0],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            OnboardingProgressDots(
              pageCount: OnboardingSlide.slides.length,
              currentPage: slide.pageIndex,
              inactiveColor: inactiveDotColor,
            ),
            const SizedBox(height: 16),
            OnboardingTactileButton(
              label: primaryActionLabel,
              showArrow: showArrowOnPrimaryAction,
              onPressed: onPrimaryAction,
            ),
            if (slide.kind == OnboardingSlideKind.modes)
              TextButton(
                onPressed: onSkip,
                child: Text(
                  skipLabel,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppColors.outline,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _IllustrationForSlide extends StatelessWidget {
  const _IllustrationForSlide({required this.kind});

  final OnboardingSlideKind kind;

  @override
  Widget build(BuildContext context) {
    return switch (kind) {
      OnboardingSlideKind.explore => const OnboardingExploreIllustration(),
      OnboardingSlideKind.collect => const OnboardingCollectIllustration(),
      OnboardingSlideKind.modes => const SizedBox.shrink(),
    };
  }
}
