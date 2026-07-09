import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../shared/theme/app_colors.dart';

class OnboardingCollectIllustration extends StatefulWidget {
  const OnboardingCollectIllustration({super.key});

  @override
  State<OnboardingCollectIllustration> createState() =>
      _OnboardingCollectIllustrationState();
}

class _OnboardingCollectIllustrationState extends State<OnboardingCollectIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.sizeOf(context).width;
        final maxWidth = constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : screenWidth - 40;
        final size = math.min(maxWidth, 320.0);

        return SizedBox(
          width: size,
          height: size,
          child: AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final t = _floatController.value;
              return Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: 0.05,
                    child: _BookBase(size: size),
                  ),
                  _FloatingLayer(
                    offset: Offset(0, math.sin(t * math.pi * 2) * -8),
                    rotation: -0.1,
                    alignment: Alignment.topRight,
                    padding: EdgeInsets.only(top: size * 0.12, right: size * 0.04),
                    child: _PostcardCard(width: size * 0.5),
                  ),
                  _FloatingLayer(
                    offset: Offset(
                      math.sin((t + 0.3) * math.pi * 2) * 6,
                      math.cos((t + 0.3) * math.pi * 2) * -10,
                    ),
                    alignment: Alignment.bottomLeft,
                    padding: EdgeInsets.only(left: size * 0.02, bottom: size * 0.18),
                    child: _TeacupToken(size: size * 0.3),
                  ),
                  _FloatingLayer(
                    offset: Offset(
                      math.sin((t + 0.6) * math.pi * 2) * 5,
                      math.cos((t + 0.6) * math.pi * 2) * -8,
                    ),
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.only(top: size * 0.04, left: size * 0.12),
                    child: _StarToken(diameter: size * 0.15, iconSize: 28),
                  ),
                  _FloatingLayer(
                    offset: Offset(
                      math.sin((t + 0.9) * math.pi * 2) * 4,
                      math.cos((t + 0.9) * math.pi * 2) * -6,
                    ),
                    alignment: Alignment.bottomRight,
                    padding: EdgeInsets.only(right: size * 0.14, bottom: size * 0.1),
                    child: _StarToken(diameter: size * 0.12, iconSize: 22),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

class _FloatingLayer extends StatelessWidget {
  const _FloatingLayer({
    required this.offset,
    required this.alignment,
    required this.padding,
    required this.child,
    this.rotation = 0,
  });

  final Offset offset;
  final Alignment alignment;
  final EdgeInsets padding;
  final Widget child;
  final double rotation;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Padding(
        padding: padding,
        child: Transform.translate(
          offset: offset,
          child: Transform.rotate(angle: rotation, child: child),
        ),
      ),
    );
  }
}

class _BookBase extends StatelessWidget {
  const _BookBase({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x268B5E3C),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.outlineVariant.withValues(alpha: 0.2),
                border: Border(
                  right: BorderSide(
                    color: AppColors.outlineVariant.withValues(alpha: 0.1),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 24,
            right: 24,
            child: Column(
              children: [
                _Line(widthFactor: 0.75),
                const SizedBox(height: 8),
                _Line(widthFactor: 1),
                const SizedBox(height: 8),
                _Line(widthFactor: 0.85),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.widthFactor});

  final double widthFactor;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      alignment: Alignment.centerLeft,
      child: Container(
        height: 2,
        decoration: BoxDecoration(
          color: AppColors.onSurface.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}

class _PostcardCard extends StatelessWidget {
  const _PostcardCard({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.surfaceVariant),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A8B5E3C),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Assets.onboarding.illustrations.collectPostcard.image(
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Container(
                width: 48,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const Spacer(),
              Icon(
                Icons.local_post_office_rounded,
                size: 16,
                color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TeacupToken extends StatelessWidget {
  const _TeacupToken({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.surfaceVariant),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F8B5E3C),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Assets.onboarding.illustrations.collectTeacup.image(
        fit: BoxFit.contain,
      ),
    );
  }
}

class _StarToken extends StatelessWidget {
  const _StarToken({required this.diameter, required this.iconSize});

  final double diameter;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        color: AppColors.starGold,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.starGold.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(
        Icons.star_rounded,
        color: Colors.white,
        size: iconSize,
      ),
    );
  }
}
