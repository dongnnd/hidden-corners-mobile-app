import 'package:flutter/material.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../domain/models/home_dashboard.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({
    required this.player,
    required this.formattedCoins,
    required this.onSettingsPressed,
    super.key,
  });

  final HomePlayerSummary player;
  final String formattedCoins;
  final VoidCallback onSettingsPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Material(
      color: AppColors.background,
      elevation: 1,
      shadowColor: AppColors.secondary.withValues(alpha: 0.12),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
          child: Row(
            children: [
              ClipOval(
                child: Assets.home.avatar.image(
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.appName,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _CurrencyPill(
                icon: Icons.monetization_on_rounded,
                iconColor: AppColors.gold,
                label: formattedCoins,
                background: AppColors.surfaceContainerHigh,
                foreground: AppColors.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              _CurrencyPill(
                icon: Icons.search_rounded,
                iconColor: Colors.white,
                label: '${player.hintCount}',
                background: AppColors.secondary,
                foreground: Colors.white,
              ),
              IconButton(
                tooltip: l10n.homeSettingsTooltip,
                onPressed: onSettingsPressed,
                icon: const Icon(
                  Icons.settings_outlined,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CurrencyPill extends StatelessWidget {
  const _CurrencyPill({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cozyShadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: foreground,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
