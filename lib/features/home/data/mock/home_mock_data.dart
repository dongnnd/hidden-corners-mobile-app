import '../../domain/models/home_dashboard.dart';

abstract final class HomeMockData {
  static const dashboard = HomeDashboard(
    player: HomePlayerSummary(
      displayName: 'Cozy Explorer',
      coinCount: 1240,
      hintCount: 3,
    ),
    continueLevel: ContinueLevel(
      levelNumber: 12,
      titleKey: 'coffeeShop',
      sceneArt: HomeSceneArt.coffeeShop,
      earnedStars: 2,
      totalStars: 3,
      objectsFound: 4,
      totalObjects: 6,
    ),
    todayGoal: TodayGoal(
      descriptionKey: 'findObjectsToday',
      rewardCoins: 100,
      currentProgress: 10,
      targetProgress: 15,
    ),
    dailyChallenge: DailyChallenge(descriptionKey: 'findBlueTeacups'),
    streakDays: [
      StreakDay(dayNumber: 1, status: StreakDayStatus.completed),
      StreakDay(dayNumber: 2, status: StreakDayStatus.completed),
      StreakDay(dayNumber: 3, status: StreakDayStatus.completed),
      StreakDay(dayNumber: 4, status: StreakDayStatus.active),
      StreakDay(dayNumber: 5, status: StreakDayStatus.locked),
    ],
    featuredChapter: FeaturedChapter(
      titleKey: 'parisBakery',
      sceneArt: HomeSceneArt.parisBakery,
      unlockCostCoins: 500,
    ),
  );
}
