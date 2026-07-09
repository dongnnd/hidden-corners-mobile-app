import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Shared cozy motion curves for onboarding illustrations.
abstract final class OnboardingFloatingMotion {
  static Offset offset({
    required double t,
    double phase = 0,
    double amplitudeX = 6,
    double amplitudeY = 10,
  }) {
    final angle = (t + phase) * math.pi * 2;
    return Offset(
      math.sin(angle) * amplitudeX,
      math.cos(angle) * amplitudeY,
    );
  }

  static double breathe({
    required double t,
    double phase = 0,
    double min = 0,
    double max = 1,
  }) {
    final angle = (t + phase) * math.pi * 2;
    final normalized = (math.sin(angle) + 1) / 2;
    return min + (max - min) * normalized;
  }
}
