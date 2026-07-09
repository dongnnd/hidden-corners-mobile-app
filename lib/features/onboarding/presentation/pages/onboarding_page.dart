import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../application/onboarding_controller.dart';
import '../../domain/models/onboarding_slide.dart';
import '../widgets/onboarding_slide_screen.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  static const _pageAnimationDuration = Duration(milliseconds: 480);
  static const _pageAnimationCurve = Curves.easeInOutCubicEmphasized;

  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    await ref.read(onboardingControllerProvider.notifier).complete();
  }

  Future<void> _onPrimaryAction(int currentPage) async {
    final isLastPage = currentPage == OnboardingSlide.slides.length - 1;
    if (isLastPage) {
      await _completeOnboarding();
      return;
    }

    await _pageController.nextPage(
      duration: _pageAnimationDuration,
      curve: _pageAnimationCurve,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(onboardingControllerProvider, (previous, next) {
      if (next.asData?.value == true) {
        context.go(const HomeRoute().location);
      }
    });

    final slides = OnboardingSlide.slides;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          itemCount: slides.length,
          physics: const BouncingScrollPhysics(
            parent: PageScrollPhysics(),
          ),
          itemBuilder: (context, index) {
            final slide = slides[index];

            return AnimatedBuilder(
              animation: _pageController,
              builder: (context, child) {
                final pageOffset = _pageOffsetFor(index);
                final fade = (1 - pageOffset.abs().clamp(0.0, 1.0) * 0.18)
                    .clamp(0.82, 1.0);
                final slideX = pageOffset * 28;

                return Opacity(
                  opacity: fade,
                  child: Transform.translate(
                    offset: Offset(slideX, 0),
                    child: child,
                  ),
                );
              },
              child: OnboardingSlideScreen(
                slide: slide,
                onPrimaryAction: () => _onPrimaryAction(index),
                onSkip: _completeOnboarding,
              ),
            );
          },
        ),
      ),
    );
  }

  double _pageOffsetFor(int index) {
    if (!_pageController.hasClients || !_pageController.position.haveDimensions) {
      return 0;
    }

    return _pageController.page! - index;
  }
}
