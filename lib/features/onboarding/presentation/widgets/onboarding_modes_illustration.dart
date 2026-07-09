import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/theme/app_colors.dart';
import 'onboarding_floating_motion.dart';

class OnboardingModesIllustration extends StatefulWidget {
  const OnboardingModesIllustration({super.key});

  @override
  State<OnboardingModesIllustration> createState() =>
      _OnboardingModesIllustrationState();
}

class _OnboardingModesIllustrationState extends State<OnboardingModesIllustration>
    with TickerProviderStateMixin {
  late final AnimationController _relaxMotionController;
  late final AnimationController _challengeMotionController;

  @override
  void initState() {
    super.initState();

    _relaxMotionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4600),
    )..repeat(reverse: true);

    _challengeMotionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _relaxMotionController.dispose();
    _challengeMotionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final width = MediaQuery.sizeOf(context).width - 40;
    final cardHeight = math.min(width * 0.72, 300.0);

    return SizedBox(
      width: width,
      height: cardHeight,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _relaxMotionController,
          _challengeMotionController,
        ]),
        builder: (context, child) {
          final relaxT = _relaxMotionController.value;
          final challengeT = _challengeMotionController.value;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _ModeCard(
                  motionT: relaxT,
                  phase: 0,
                  showsLeftHalf: true,
                  label: l10n.onboardingRelaxModeLabel,
                  labelColor: const Color(0xFFE8A88A),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ModeCard(
                  motionT: challengeT,
                  phase: 0.5,
                  showsLeftHalf: false,
                  label: l10n.onboardingChallengeModeLabel,
                  labelColor: const Color(0xFF496800),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.motionT,
    required this.phase,
    required this.showsLeftHalf,
    required this.label,
    required this.labelColor,
  });

  final double motionT;
  final double phase;
  final bool showsLeftHalf;
  final String label;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    final floatOffset = OnboardingFloatingMotion.offset(
      t: motionT,
      phase: phase,
      amplitudeX: showsLeftHalf ? 3 : 5,
      amplitudeY: showsLeftHalf ? 7 : 9,
    );
    final tilt = math.sin((motionT + phase) * math.pi * 2) *
        (showsLeftHalf ? 0.012 : -0.015);

    return Transform.translate(
      offset: floatOffset,
      child: Transform.rotate(
        angle: tilt,
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.surfaceContainerHigh,
                width: 3,
              ),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.cozyShadow,
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Assets.onboarding.illustrations.modesSplit.image(
                    fit: BoxFit.cover,
                    alignment: showsLeftHalf
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                  ),
                ),
                Positioned(
                  left: 6,
                  right: 6,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: labelColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
