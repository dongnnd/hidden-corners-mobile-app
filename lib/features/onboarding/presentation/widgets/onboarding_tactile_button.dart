import 'package:flutter/material.dart';

import '../../../../shared/theme/app_colors.dart';

class OnboardingTactileButton extends StatefulWidget {
  const OnboardingTactileButton({
    required this.label,
    required this.onPressed,
    this.showArrow = true,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final bool showArrow;

  @override
  State<OnboardingTactileButton> createState() => _OnboardingTactileButtonState();
}

class _OnboardingTactileButtonState extends State<OnboardingTactileButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _isPressed ? 4 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(999),
          boxShadow: _isPressed
              ? null
              : const [
                  BoxShadow(
                    color: AppColors.secondaryShadow,
                    offset: Offset(0, 4),
                  ),
                ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.label,
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppColors.onSecondary,
              ),
            ),
            if (widget.showArrow) ...[
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.onSecondary,
                size: 20,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
