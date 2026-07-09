import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../shared/theme/app_colors.dart';
import 'onboarding_floating_motion.dart';

class OnboardingExploreIllustration extends StatefulWidget {
  const OnboardingExploreIllustration({super.key});

  @override
  State<OnboardingExploreIllustration> createState() =>
      _OnboardingExploreIllustrationState();
}

class _OnboardingExploreIllustrationState extends State<OnboardingExploreIllustration>
    with TickerProviderStateMixin {
  bool _foundStar = false;
  Timer? _starRevealTimer;
  late final AnimationController _sceneMotionController;
  late final AnimationController _pulseController;
  late final AnimationController _trayMotionController;

  @override
  void initState() {
    super.initState();

    _sceneMotionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 7000),
    )..repeat(reverse: true);

    _trayMotionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _starRevealTimer = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _foundStar = true);
        _pulseController.stop();
      }
    });
  }

  @override
  void dispose() {
    _starRevealTimer?.cancel();
    _sceneMotionController.dispose();
    _trayMotionController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.sizeOf(context).width;
        final width = constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : screenWidth - 40;
        final height = width * 1.25;

        return SizedBox(
          width: width,
          height: height,
          child: AnimatedBuilder(
            animation: Listenable.merge([
              _sceneMotionController,
              _trayMotionController,
              _pulseController,
            ]),
            builder: (context, child) {
              final sceneT = _sceneMotionController.value;
              final trayT = _trayMotionController.value;
              final sceneScale = OnboardingFloatingMotion.breathe(
                t: sceneT,
                min: 1.02,
                max: 1.07,
              );
              final scenePanX = OnboardingFloatingMotion.offset(
                t: sceneT,
                phase: 0.15,
                amplitudeX: 10,
                amplitudeY: 0,
              ).dx;
              final scenePanY = OnboardingFloatingMotion.offset(
                t: sceneT,
                phase: 0.35,
                amplitudeX: 0,
                amplitudeY: 8,
              ).dy;
              final trayOffset = OnboardingFloatingMotion.offset(
                t: trayT,
                phase: 0.1,
                amplitudeX: 3,
                amplitudeY: 6,
              );

              return Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.surfaceVariant),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.cozyShadow,
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Transform.translate(
                      offset: Offset(scenePanX, scenePanY),
                      child: Transform.scale(
                        scale: sceneScale,
                        child: Assets.onboarding.illustrations.exploreScene.image(
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.center,
                          colors: [
                            Color(0xCCFDF8F7),
                            Colors.transparent,
                          ],
                          stops: [0.0, 0.55],
                        ),
                      ),
                    ),
                    Positioned(
                      left: width * 0.28,
                      top: height * 0.36,
                      child: _StarHotspot(
                        foundStar: _foundStar,
                        pulseValue: _pulseController.value,
                        floatT: trayT,
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 16,
                      child: Transform.translate(
                        offset: trayOffset,
                        child: _ObjectTray(foundStar: _foundStar, trayT: trayT),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _StarHotspot extends StatelessWidget {
  const _StarHotspot({
    required this.foundStar,
    required this.pulseValue,
    required this.floatT,
  });

  final bool foundStar;
  final double pulseValue;
  final double floatT;

  @override
  Widget build(BuildContext context) {
    final floatOffset = OnboardingFloatingMotion.offset(
      t: floatT,
      phase: 0.55,
      amplitudeX: 4,
      amplitudeY: 7,
    );
    final pulse = foundStar ? 0.0 : 6 + (pulseValue * 12);

    return Transform.translate(
      offset: floatOffset,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        width: foundStar ? 52 : 48,
        height: foundStar ? 52 : 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.gold, width: 2),
          color: foundStar
              ? AppColors.gold.withValues(alpha: 0.42)
              : Colors.white.withValues(alpha: 0.2),
          boxShadow: foundStar
              ? [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.35),
                    blurRadius: 14,
                    spreadRadius: 2,
                  ),
                ]
              : [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.35),
                    blurRadius: 0,
                    spreadRadius: pulse,
                  ),
                ],
        ),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: foundStar ? 1 : 0,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.6, end: foundStar ? 1.1 : 0.6),
            duration: const Duration(milliseconds: 420),
            curve: Curves.elasticOut,
            builder: (context, scale, child) {
              return Transform.scale(
                scale: foundStar ? scale : 1,
                child: child,
              );
            },
            child: const Icon(
              Icons.star_rounded,
              color: AppColors.gold,
              size: 26,
            ),
          ),
        ),
      ),
    );
  }
}

class _ObjectTray extends StatelessWidget {
  const _ObjectTray({required this.foundStar, required this.trayT});

  final bool foundStar;
  final double trayT;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.surfaceVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const _TrayIcon(icon: Icons.vpn_key_outlined, isActive: false),
            _TrayIcon(
              icon: Icons.star_rounded,
              isActive: true,
              pulseT: trayT,
              emphasize: foundStar,
            ),
            const _TrayIcon(icon: Icons.menu_book_outlined, isActive: false),
            const _TrayIcon(icon: Icons.local_cafe_outlined, isActive: false),
          ],
        ),
      ),
    );
  }
}

class _TrayIcon extends StatelessWidget {
  const _TrayIcon({
    required this.icon,
    required this.isActive,
    this.pulseT = 0,
    this.emphasize = false,
  });

  final IconData icon;
  final bool isActive;
  final double pulseT;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final activeScale = isActive && emphasize
        ? 1 + (math.sin(pulseT * math.pi * 2) * 0.06)
        : 1.0;

    return Transform.scale(
      scale: activeScale,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.gold.withValues(alpha: emphasize ? 0.28 : 0.2)
              : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
          border: isActive ? Border.all(color: AppColors.gold, width: 1.5) : null,
          boxShadow: isActive && emphasize
              ? [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.25),
                    blurRadius: 10,
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          color: isActive ? AppColors.gold : AppColors.onSurface,
          size: 20,
        ),
      ),
    );
  }
}
