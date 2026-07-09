enum OnboardingSlideKind {
  explore,
  modes,
  collect,
}

class OnboardingSlide {
  const OnboardingSlide({
    required this.kind,
    required this.pageIndex,
  });

  final OnboardingSlideKind kind;
  final int pageIndex;

  static const slides = <OnboardingSlide>[
    OnboardingSlide(kind: OnboardingSlideKind.explore, pageIndex: 0),
    OnboardingSlide(kind: OnboardingSlideKind.modes, pageIndex: 1),
    OnboardingSlide(kind: OnboardingSlideKind.collect, pageIndex: 2),
  ];
}
