import 'package:flutter/material.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../domain/models/home_dashboard.dart';

class StreakRewardCard extends StatelessWidget {
  const StreakRewardCard({required this.days, super.key});

  final List<StreakDay> days;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.surfaceContainerHigh),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cozyShadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.homeStreakReward,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              for (var index = 0; index < days.length; index++) ...[
                if (index > 0)
                  Expanded(
                    child: Container(
                      height: 1,
                      color: AppColors.surfaceContainerHigh,
                    ),
                  ),
                _StreakDayNode(day: days[index]),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _StreakDayNode extends StatelessWidget {
  const _StreakDayNode({required this.day});

  final StreakDay day;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isActive = day.status == StreakDayStatus.active;
    final isCompleted = day.status == StreakDayStatus.completed;
    final size = isActive ? 48.0 : 40.0;

    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted
                ? AppColors.surfaceVariant
                : isActive
                ? null
                : AppColors.surfaceContainer,
            gradient: isActive
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.gold, Color(0xFFF3E5AB), AppColors.gold],
                  )
                : null,
            border: day.status == StreakDayStatus.locked
                ? Border.all(color: AppColors.outlineVariant, width: 2)
                : null,
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: AppColors.gold.withValues(alpha: 0.35),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            isCompleted
                ? Icons.check_rounded
                : isActive
                ? Icons.card_giftcard_rounded
                : Icons.lock_outline_rounded,
            size: 18,
            color: isActive
                ? Colors.white
                : isCompleted
                ? AppColors.onSurfaceVariant
                : AppColors.outlineVariant,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.homeStreakDay(day.dayNumber),
          style: TextStyle(
            fontWeight: isActive ? FontWeight.w800 : FontWeight.w700,
            fontSize: 12,
            color: isActive
                ? AppColors.secondary
                : isCompleted
                ? AppColors.onSurfaceVariant
                : AppColors.outline,
          ),
        ),
      ],
    );
  }
}
