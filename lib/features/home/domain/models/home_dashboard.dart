enum HomeSceneArt { coffeeShop, parisBakery }

enum StreakDayStatus { completed, active, locked }

class HomePlayerSummary {
  const HomePlayerSummary({
    required this.displayName,
    required this.coinCount,
    required this.hintCount,
  });

  final String displayName;
  final int coinCount;
  final int hintCount;
}

class ContinueLevel {
  const ContinueLevel({
    required this.levelNumber,
    required this.titleKey,
    required this.sceneArt,
    required this.earnedStars,
    required this.totalStars,
    required this.objectsFound,
    required this.totalObjects,
  });

  final int levelNumber;
  final String titleKey;
  final HomeSceneArt sceneArt;
  final int earnedStars;
  final int totalStars;
  final int objectsFound;
  final int totalObjects;

  double get objectsProgress {
    if (totalObjects <= 0) {
      return 0;
    }
    return objectsFound / totalObjects;
  }
}

class TodayGoal {
  const TodayGoal({
    required this.descriptionKey,
    required this.rewardCoins,
    required this.currentProgress,
    required this.targetProgress,
  });

  final String descriptionKey;
  final int rewardCoins;
  final int currentProgress;
  final int targetProgress;

  double get progress {
    if (targetProgress <= 0) {
      return 0;
    }
    return currentProgress / targetProgress;
  }
}

class DailyChallenge {
  const DailyChallenge({required this.descriptionKey});

  final String descriptionKey;
}

class StreakDay {
  const StreakDay({required this.dayNumber, required this.status});

  final int dayNumber;
  final StreakDayStatus status;
}

class FeaturedChapter {
  const FeaturedChapter({
    required this.titleKey,
    required this.sceneArt,
    required this.unlockCostCoins,
  });

  final String titleKey;
  final HomeSceneArt sceneArt;
  final int unlockCostCoins;
}

class HomeDashboard {
  const HomeDashboard({
    required this.player,
    required this.continueLevel,
    required this.todayGoal,
    required this.dailyChallenge,
    required this.streakDays,
    required this.featuredChapter,
  });

  final HomePlayerSummary player;
  final ContinueLevel continueLevel;
  final TodayGoal todayGoal;
  final DailyChallenge dailyChallenge;
  final List<StreakDay> streakDays;
  final FeaturedChapter featuredChapter;
}
