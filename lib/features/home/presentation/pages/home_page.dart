import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/ui/app_loading_view.dart';
import '../../application/home_dashboard_controller.dart';
import '../../domain/models/home_dashboard.dart';
import '../widgets/continue_playing_card.dart';
import '../widgets/featured_chapter_card.dart';
import '../widgets/home_dashboard_copy.dart';
import '../widgets/home_goal_cards.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/streak_reward_card.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dashboardAsync = ref.watch(homeDashboardControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: dashboardAsync.when(
        loading: () => AppLoadingView(
          title: l10n.startupTitle,
          subtitle: l10n.startupSubtitle,
        ),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.unknownError, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => ref
                      .read(homeDashboardControllerProvider.notifier)
                      .refresh(),
                  child: Text(l10n.onboardingNext),
                ),
              ],
            ),
          ),
        ),
        data: (dashboard) {
          return switch (_tabIndex) {
            0 => _HomeDashboardView(
              dashboard: dashboard,
              onPlayPressed: () => _showComingSoon(context, l10n.homePlay),
              onDailyPressed: () =>
                  _showComingSoon(context, l10n.homePlayDaily),
              onUnlockPressed: () => _showComingSoon(context, l10n.homeUnlock),
              onSettingsPressed: () =>
                  _showComingSoon(context, l10n.homeSettingsTooltip),
            ),
            1 => _PlaceholderTab(title: l10n.navChapters),
            2 => _PlaceholderTab(title: l10n.navCollection),
            _ => _PlaceholderTab(title: l10n.navProfile),
          };
        },
      ),
      bottomNavigationBar: _HomeBottomNav(
        selectedIndex: _tabIndex,
        onSelected: (index) => setState(() => _tabIndex = index),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(action)));
  }
}

class _HomeDashboardView extends StatelessWidget {
  const _HomeDashboardView({
    required this.dashboard,
    required this.onPlayPressed,
    required this.onDailyPressed,
    required this.onUnlockPressed,
    required this.onSettingsPressed,
  });

  final HomeDashboard dashboard;
  final VoidCallback onPlayPressed;
  final VoidCallback onDailyPressed;
  final VoidCallback onUnlockPressed;
  final VoidCallback onSettingsPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        HomeTopBar(
          player: dashboard.player,
          formattedCoins: dashboard.formattedCoins(),
          onSettingsPressed: onSettingsPressed,
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              ContinuePlayingCard(
                level: dashboard.continueLevel,
                title: dashboard.continueLevelTitle(l10n),
                onPlayPressed: onPlayPressed,
              ),
              const SizedBox(height: 16),
              TodayGoalCard(
                goal: dashboard.todayGoal,
                description: dashboard.todayGoalDescription(l10n),
              ),
              const SizedBox(height: 16),
              DailyChallengeCard(
                challenge: dashboard.dailyChallenge,
                description: dashboard.dailyChallengeDescription(l10n),
                onPlayPressed: onDailyPressed,
              ),
              const SizedBox(height: 16),
              StreakRewardCard(days: dashboard.streakDays),
              const SizedBox(height: 24),
              FeaturedChapterCard(
                chapter: dashboard.featuredChapter,
                title: dashboard.featuredChapterTitle(l10n),
                onUnlockPressed: onUnlockPressed,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HomeBottomNav extends StatelessWidget {
  const _HomeBottomNav({required this.selectedIndex, required this.onSelected});

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = [
      (Icons.home_rounded, Icons.home_outlined, l10n.navHome),
      (Icons.map_rounded, Icons.map_outlined, l10n.navChapters),
      (
        Icons.auto_stories_rounded,
        Icons.auto_stories_outlined,
        l10n.navCollection,
      ),
      (Icons.person_rounded, Icons.person_outline_rounded, l10n.navProfile),
    ];

    return Material(
      color: AppColors.surfaceContainerLow,
      elevation: 8,
      shadowColor: AppColors.secondary.withValues(alpha: 0.12),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
          child: Row(
            children: [
              for (var index = 0; index < items.length; index++)
                Expanded(
                  child: _NavItem(
                    selected: selectedIndex == index,
                    selectedIcon: items[index].$1,
                    icon: items[index].$2,
                    label: items[index].$3,
                    onTap: () => onSelected(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.selected,
    required this.selectedIcon,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final bool selected;
  final IconData selectedIcon;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.secondaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? selectedIcon : icon,
              color: selected
                  ? AppColors.onSecondaryContainer
                  : AppColors.onSurfaceVariant,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: selected
                    ? AppColors.onSecondaryContainer
                    : AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      ),
    );
  }
}
