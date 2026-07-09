import 'package:flutter/material.dart';

import '../../../../shared/theme/app_colors.dart';

class HomeTactileButton extends StatefulWidget {
  const HomeTactileButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.dense = false,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool dense;

  @override
  State<HomeTactileButton> createState() => _HomeTactileButtonState();
}

class _HomeTactileButtonState extends State<HomeTactileButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onPressed();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.translationValues(0, _pressed ? 4 : 0, 0),
        padding: EdgeInsets.symmetric(
          horizontal: widget.dense ? 20 : 24,
          vertical: widget.dense ? 10 : 12,
        ),
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(999),
          boxShadow: _pressed
              ? null
              : const [
                  BoxShadow(
                    color: AppColors.secondaryShadow,
                    offset: Offset(0, 4),
                  ),
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
            if (widget.icon != null) ...[
              const SizedBox(width: 4),
              Icon(widget.icon, color: Colors.white, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}

class HomeProgressBar extends StatelessWidget {
  const HomeProgressBar({
    required this.progress,
    this.color = AppColors.secondary,
    this.gradient,
    super.key,
  });

  final double progress;
  final Color color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: 12,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.progressTrack),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress.clamp(0.0, 1.0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: gradient == null ? color : null,
                  gradient: gradient,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
