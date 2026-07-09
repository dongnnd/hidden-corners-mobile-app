// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Hidden Corners';

  @override
  String get startupTitle => 'Opening cozy corners';

  @override
  String get startupSubtitle =>
      'Restoring your explorer profile and preparing hidden-object chapters.';

  @override
  String get loginTitle => 'Start exploring';

  @override
  String get loginSubtitle =>
      'Enter the demo player profile to preview the Hidden Corners game shell.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get invalidEmail => 'Enter a valid email address.';

  @override
  String get invalidPassword => 'Password must be at least 8 characters.';

  @override
  String get demoCredentialsTitle => 'Demo credentials';

  @override
  String demoCredentialsBody(Object email, Object password) {
    return 'Use $email / $password to enter the cozy demo.';
  }

  @override
  String get unauthorizedError =>
      'Those credentials do not match the demo explorer.';

  @override
  String get networkError =>
      'The request could not be completed. Please try again.';

  @override
  String get storageError => 'Something went wrong while reading local data.';

  @override
  String get firebaseError => 'Firebase is not ready for this environment yet.';

  @override
  String get unknownError => 'Something unexpected happened.';

  @override
  String get homeTitle => 'Hidden Corners';

  @override
  String get homeSubtitle =>
      'Explore cozy scenes, find hidden objects, and collect little memories.';

  @override
  String signedInAs(Object name) {
    return 'Signed in as $name';
  }

  @override
  String get currentFlavor => 'Current flavor';

  @override
  String get currentApiUrl => 'API base URL';

  @override
  String get currentFirebaseState => 'Firebase mode';

  @override
  String get firebaseDisabled => 'Disabled until real project config is added';

  @override
  String get signOut => 'Sign out';

  @override
  String get sampleChecklistTitle => 'Game foundation';

  @override
  String get sampleChecklistBody =>
      'Home, chapters, collection, profile, auth shell, Riverpod, Go Router, Dio, secure storage, flavors, and localization.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStartPlaying => 'Start Playing';

  @override
  String get onboardingExploreTitle => 'Explore cozy hidden worlds';

  @override
  String get onboardingExploreBody =>
      'Find hidden objects in beautifully illustrated scenes from around the world.';

  @override
  String get onboardingModesTitle => 'Relax or challenge yourself';

  @override
  String get onboardingModesBody =>
      'Play in Relax Mode for calm discovery or Challenge Mode for a faster puzzle experience.';

  @override
  String get onboardingCollectTitle => 'Collect memories and unlock chapters';

  @override
  String get onboardingCollectBody =>
      'Earn stars, collect charming objects, and unlock new cozy locations.';

  @override
  String get onboardingRelaxModeLabel => 'RELAX MODE';

  @override
  String get onboardingChallengeModeLabel => 'CHALLENGE';

  @override
  String get navHome => 'Home';

  @override
  String get navChapters => 'Chapters';

  @override
  String get navCollection => 'Collection';

  @override
  String get navProfile => 'Profile';

  @override
  String get homeContinuePlaying => 'Continue Playing';

  @override
  String get homePlay => 'Play';

  @override
  String get homeObjectsFound => 'Objects Found';

  @override
  String homeLevelBadge(int level) {
    return 'Level $level';
  }

  @override
  String get homeCoffeeShopTitle => 'Coffee Shop';

  @override
  String get homeTodaysGoal => 'Today\'s Goal';

  @override
  String get homeFindObjectsToday => 'Find 15 objects today';

  @override
  String get homeProgress => 'Progress';

  @override
  String homeProgressValue(int current, int total) {
    return '$current/$total';
  }

  @override
  String homeRewardCoins(int amount) {
    return '+$amount';
  }

  @override
  String get homeDailyChallenge => 'Daily Challenge';

  @override
  String get homeFindBlueTeacups => 'Find 5 Blue Teacups';

  @override
  String get homePlayDaily => 'Play Daily';

  @override
  String get homeStreakReward => 'Streak Reward';

  @override
  String homeStreakDay(int day) {
    return 'Day $day';
  }

  @override
  String get homeFeaturedChapter => 'Featured Chapter';

  @override
  String get homeParisBakeryTitle => 'Paris Bakery';

  @override
  String get homeUnlock => 'Unlock';

  @override
  String homeUnlockCost(int amount) {
    return '$amount';
  }

  @override
  String get homeSettingsTooltip => 'Settings';
}
