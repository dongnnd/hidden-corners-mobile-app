import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Hidden Corners'**
  String get appName;

  /// No description provided for @startupTitle.
  ///
  /// In en, this message translates to:
  /// **'Opening cozy corners'**
  String get startupTitle;

  /// No description provided for @startupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restoring your explorer profile and preparing hidden-object chapters.'**
  String get startupSubtitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Start exploring'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the demo player profile to preview the Hidden Corners game shell.'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @invalidPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get invalidPassword;

  /// No description provided for @demoCredentialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo credentials'**
  String get demoCredentialsTitle;

  /// No description provided for @demoCredentialsBody.
  ///
  /// In en, this message translates to:
  /// **'Use {email} / {password} to enter the cozy demo.'**
  String demoCredentialsBody(Object email, Object password);

  /// No description provided for @unauthorizedError.
  ///
  /// In en, this message translates to:
  /// **'Those credentials do not match the demo explorer.'**
  String get unauthorizedError;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'The request could not be completed. Please try again.'**
  String get networkError;

  /// No description provided for @storageError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while reading local data.'**
  String get storageError;

  /// No description provided for @firebaseError.
  ///
  /// In en, this message translates to:
  /// **'Firebase is not ready for this environment yet.'**
  String get firebaseError;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Something unexpected happened.'**
  String get unknownError;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Hidden Corners'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore cozy scenes, find hidden objects, and collect little memories.'**
  String get homeSubtitle;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String signedInAs(Object name);

  /// No description provided for @currentFlavor.
  ///
  /// In en, this message translates to:
  /// **'Current flavor'**
  String get currentFlavor;

  /// No description provided for @currentApiUrl.
  ///
  /// In en, this message translates to:
  /// **'API base URL'**
  String get currentApiUrl;

  /// No description provided for @currentFirebaseState.
  ///
  /// In en, this message translates to:
  /// **'Firebase mode'**
  String get currentFirebaseState;

  /// No description provided for @firebaseDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled until real project config is added'**
  String get firebaseDisabled;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @sampleChecklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Game foundation'**
  String get sampleChecklistTitle;

  /// No description provided for @sampleChecklistBody.
  ///
  /// In en, this message translates to:
  /// **'Home, chapters, collection, profile, auth shell, Riverpod, Go Router, Dio, secure storage, flavors, and localization.'**
  String get sampleChecklistBody;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStartPlaying.
  ///
  /// In en, this message translates to:
  /// **'Start Playing'**
  String get onboardingStartPlaying;

  /// No description provided for @onboardingExploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore cozy hidden worlds'**
  String get onboardingExploreTitle;

  /// No description provided for @onboardingExploreBody.
  ///
  /// In en, this message translates to:
  /// **'Find hidden objects in beautifully illustrated scenes from around the world.'**
  String get onboardingExploreBody;

  /// No description provided for @onboardingModesTitle.
  ///
  /// In en, this message translates to:
  /// **'Relax or challenge yourself'**
  String get onboardingModesTitle;

  /// No description provided for @onboardingModesBody.
  ///
  /// In en, this message translates to:
  /// **'Play in Relax Mode for calm discovery or Challenge Mode for a faster puzzle experience.'**
  String get onboardingModesBody;

  /// No description provided for @onboardingCollectTitle.
  ///
  /// In en, this message translates to:
  /// **'Collect memories and unlock chapters'**
  String get onboardingCollectTitle;

  /// No description provided for @onboardingCollectBody.
  ///
  /// In en, this message translates to:
  /// **'Earn stars, collect charming objects, and unlock new cozy locations.'**
  String get onboardingCollectBody;

  /// No description provided for @onboardingRelaxModeLabel.
  ///
  /// In en, this message translates to:
  /// **'RELAX MODE'**
  String get onboardingRelaxModeLabel;

  /// No description provided for @onboardingChallengeModeLabel.
  ///
  /// In en, this message translates to:
  /// **'CHALLENGE'**
  String get onboardingChallengeModeLabel;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get navChapters;

  /// No description provided for @navCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get navCollection;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @homeContinuePlaying.
  ///
  /// In en, this message translates to:
  /// **'Continue Playing'**
  String get homeContinuePlaying;

  /// No description provided for @homePlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get homePlay;

  /// No description provided for @homeObjectsFound.
  ///
  /// In en, this message translates to:
  /// **'Objects Found'**
  String get homeObjectsFound;

  /// No description provided for @homeLevelBadge.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String homeLevelBadge(int level);

  /// No description provided for @homeCoffeeShopTitle.
  ///
  /// In en, this message translates to:
  /// **'Coffee Shop'**
  String get homeCoffeeShopTitle;

  /// No description provided for @homeTodaysGoal.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Goal'**
  String get homeTodaysGoal;

  /// No description provided for @homeFindObjectsToday.
  ///
  /// In en, this message translates to:
  /// **'Find 15 objects today'**
  String get homeFindObjectsToday;

  /// No description provided for @homeProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get homeProgress;

  /// No description provided for @homeProgressValue.
  ///
  /// In en, this message translates to:
  /// **'{current}/{total}'**
  String homeProgressValue(int current, int total);

  /// No description provided for @homeRewardCoins.
  ///
  /// In en, this message translates to:
  /// **'+{amount}'**
  String homeRewardCoins(int amount);

  /// No description provided for @homeDailyChallenge.
  ///
  /// In en, this message translates to:
  /// **'Daily Challenge'**
  String get homeDailyChallenge;

  /// No description provided for @homeFindBlueTeacups.
  ///
  /// In en, this message translates to:
  /// **'Find 5 Blue Teacups'**
  String get homeFindBlueTeacups;

  /// No description provided for @homePlayDaily.
  ///
  /// In en, this message translates to:
  /// **'Play Daily'**
  String get homePlayDaily;

  /// No description provided for @homeStreakReward.
  ///
  /// In en, this message translates to:
  /// **'Streak Reward'**
  String get homeStreakReward;

  /// No description provided for @homeStreakDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String homeStreakDay(int day);

  /// No description provided for @homeFeaturedChapter.
  ///
  /// In en, this message translates to:
  /// **'Featured Chapter'**
  String get homeFeaturedChapter;

  /// No description provided for @homeParisBakeryTitle.
  ///
  /// In en, this message translates to:
  /// **'Paris Bakery'**
  String get homeParisBakeryTitle;

  /// No description provided for @homeUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get homeUnlock;

  /// No description provided for @homeUnlockCost.
  ///
  /// In en, this message translates to:
  /// **'{amount}'**
  String homeUnlockCost(int amount);

  /// No description provided for @homeSettingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homeSettingsTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
