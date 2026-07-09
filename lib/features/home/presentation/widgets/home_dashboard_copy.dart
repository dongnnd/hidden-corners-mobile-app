import '../../../../gen/assets.gen.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/models/home_dashboard.dart';

extension HomeDashboardCopy on HomeDashboard {
  String continueLevelTitle(AppLocalizations l10n) {
    return switch (continueLevel.titleKey) {
      'coffeeShop' => l10n.homeCoffeeShopTitle,
      _ => continueLevel.titleKey,
    };
  }

  String todayGoalDescription(AppLocalizations l10n) {
    return switch (todayGoal.descriptionKey) {
      'findObjectsToday' => l10n.homeFindObjectsToday,
      _ => todayGoal.descriptionKey,
    };
  }

  String dailyChallengeDescription(AppLocalizations l10n) {
    return switch (dailyChallenge.descriptionKey) {
      'findBlueTeacups' => l10n.homeFindBlueTeacups,
      _ => dailyChallenge.descriptionKey,
    };
  }

  String featuredChapterTitle(AppLocalizations l10n) {
    return switch (featuredChapter.titleKey) {
      'parisBakery' => l10n.homeParisBakeryTitle,
      _ => featuredChapter.titleKey,
    };
  }

  String formattedCoins() {
    final value = player.coinCount.toString();
    final buffer = StringBuffer();
    for (var index = 0; index < value.length; index++) {
      final reverseIndex = value.length - index;
      buffer.write(value[index]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write(',');
      }
    }
    return buffer.toString();
  }
}

extension HomeSceneArtX on HomeSceneArt {
  AssetGenImage get asset {
    return switch (this) {
      HomeSceneArt.coffeeShop => Assets.home.continuePlaying,
      HomeSceneArt.parisBakery => Assets.home.featuredParis,
    };
  }
}
