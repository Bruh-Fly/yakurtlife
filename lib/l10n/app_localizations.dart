import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('vi'),
    Locale('zh')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'YakurtLife'**
  String get appName;

  /// No description provided for @navDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get navDiary;

  /// No description provided for @navRecipes.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get navRecipes;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navPro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get navPro;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @eaten.
  ///
  /// In en, this message translates to:
  /// **'Eaten'**
  String get eaten;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @burned.
  ///
  /// In en, this message translates to:
  /// **'Burned'**
  String get burned;

  /// No description provided for @nutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutrition;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @breakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get breakfast;

  /// No description provided for @lunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get lunch;

  /// No description provided for @dinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get dinner;

  /// No description provided for @snacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get snacks;

  /// No description provided for @calories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get calories;

  /// No description provided for @protein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get protein;

  /// No description provided for @carbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get carbs;

  /// No description provided for @carbohydrates.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrates'**
  String get carbohydrates;

  /// No description provided for @fat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get fat;

  /// No description provided for @totalFat.
  ///
  /// In en, this message translates to:
  /// **'Total fat'**
  String get totalFat;

  /// No description provided for @kcal.
  ///
  /// In en, this message translates to:
  /// **'kcal'**
  String get kcal;

  /// No description provided for @kcalPerDay.
  ///
  /// In en, this message translates to:
  /// **'kcal / day'**
  String get kcalPerDay;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goal;

  /// No description provided for @meals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get meals;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @doneCount.
  ///
  /// In en, this message translates to:
  /// **'Done · {count} added'**
  String doneCount(int count);

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueBtn;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @barcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get barcode;

  /// No description provided for @voiceText.
  ///
  /// In en, this message translates to:
  /// **'Voice/Text'**
  String get voiceText;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @preparingShare.
  ///
  /// In en, this message translates to:
  /// **'Preparing share…'**
  String get preparingShare;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @loadingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loadingEllipsis;

  /// No description provided for @notSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get notSignedIn;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @stepsUnit.
  ///
  /// In en, this message translates to:
  /// **'steps'**
  String get stepsUnit;

  /// No description provided for @daysUnit.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysUnit;

  /// No description provided for @minUnit.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minUnit;

  /// No description provided for @cupsUnit.
  ///
  /// In en, this message translates to:
  /// **'cups'**
  String get cupsUnit;

  /// No description provided for @activeStatus.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeStatus;

  /// No description provided for @disabledStatus.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabledStatus;

  /// No description provided for @errorDefault.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while connecting. Please try again.'**
  String get errorDefault;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server is taking too long to respond. Please try again shortly.'**
  String get errorTimeout;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Unable to reach the server. Check your internet connection and try again.'**
  String get errorNetwork;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'You have used today’s food analysis allowance. New scans are available at midnight.'**
  String get errorRateLimited;

  /// No description provided for @errorImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Image must be smaller than 150 KB.'**
  String get errorImageTooLarge;

  /// No description provided for @errorProfileUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Profile is not available.'**
  String get errorProfileUnavailable;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed. Please try again.'**
  String get signInFailed;

  /// No description provided for @noSavedProfileFound.
  ///
  /// In en, this message translates to:
  /// **'No saved profile was found for this account. Check your Google account or internet connection and try again.'**
  String get noSavedProfileFound;

  /// No description provided for @welcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Balanced eating,\naligned with your goal.'**
  String get welcomeHeadline;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log meals and track nutrition every day.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeBenefitPhoto.
  ///
  /// In en, this message translates to:
  /// **'Analyze meals from photos'**
  String get welcomeBenefitPhoto;

  /// No description provided for @welcomeBenefitMacros.
  ///
  /// In en, this message translates to:
  /// **'Track calories and macros'**
  String get welcomeBenefitMacros;

  /// No description provided for @welcomeBenefitGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals tailored to you'**
  String get welcomeBenefitGoals;

  /// No description provided for @welcomeHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get welcomeHaveAccount;

  /// No description provided for @onboardingStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String onboardingStepOf(int step, int total);

  /// No description provided for @onboardingPrivacyHint.
  ///
  /// In en, this message translates to:
  /// **'This information is only used to personalize your goals.'**
  String get onboardingPrivacyHint;

  /// No description provided for @onboardingEyebrowGoal.
  ///
  /// In en, this message translates to:
  /// **'GOAL'**
  String get onboardingEyebrowGoal;

  /// No description provided for @onboardingEyebrowRate.
  ///
  /// In en, this message translates to:
  /// **'PACE'**
  String get onboardingEyebrowRate;

  /// No description provided for @onboardingEyebrowBody.
  ///
  /// In en, this message translates to:
  /// **'BODY INFO'**
  String get onboardingEyebrowBody;

  /// No description provided for @onboardingEyebrowTarget.
  ///
  /// In en, this message translates to:
  /// **'YOUR GOAL'**
  String get onboardingEyebrowTarget;

  /// No description provided for @onboardingEyebrowActivity.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY'**
  String get onboardingEyebrowActivity;

  /// No description provided for @onboardingEyebrowDiet.
  ///
  /// In en, this message translates to:
  /// **'EATING HABITS'**
  String get onboardingEyebrowDiet;

  /// No description provided for @onboardingEyebrowMeals.
  ///
  /// In en, this message translates to:
  /// **'MEAL SCHEDULE'**
  String get onboardingEyebrowMeals;

  /// No description provided for @onboardingEyebrowRecovery.
  ///
  /// In en, this message translates to:
  /// **'RECOVERY'**
  String get onboardingEyebrowRecovery;

  /// No description provided for @onboardingEyebrowPersonal.
  ///
  /// In en, this message translates to:
  /// **'PERSONALIZE'**
  String get onboardingEyebrowPersonal;

  /// No description provided for @onboardingGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like to achieve?'**
  String get onboardingGoalTitle;

  /// No description provided for @onboardingGoalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We’ll personalize your plan based on your goal.'**
  String get onboardingGoalSubtitle;

  /// No description provided for @onboardingRateTitle.
  ///
  /// In en, this message translates to:
  /// **'How fast would you like to progress?'**
  String get onboardingRateTitle;

  /// No description provided for @onboardingRateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This estimate is just a starting point—you can adjust it anytime.'**
  String get onboardingRateSubtitle;

  /// No description provided for @onboardingSexTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your biological sex?'**
  String get onboardingSexTitle;

  /// No description provided for @onboardingSexSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This helps estimate your daily energy needs more accurately.'**
  String get onboardingSexSubtitle;

  /// No description provided for @onboardingNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onboardingNameTitle;

  /// No description provided for @onboardingNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your name will appear in greetings and your plan.'**
  String get onboardingNameSubtitle;

  /// No description provided for @onboardingNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onboardingNameLabel;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get onboardingNameHint;

  /// No description provided for @onboardingWelcomeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome,'**
  String get onboardingWelcomeGreeting;

  /// No description provided for @onboardingWelcomePlain.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get onboardingWelcomePlain;

  /// No description provided for @onboardingWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Let’s finish a few quick details to create your personalized plan.'**
  String get onboardingWelcomeMessage;

  /// No description provided for @onboardingAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'How old are you?'**
  String get onboardingAgeTitle;

  /// No description provided for @onboardingAgeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Age affects how much energy your body uses.'**
  String get onboardingAgeSubtitle;

  /// No description provided for @onboardingAgeUnit.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get onboardingAgeUnit;

  /// No description provided for @onboardingHeightTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your height?'**
  String get onboardingHeightTitle;

  /// No description provided for @onboardingHeightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust the slider to the closest measurement.'**
  String get onboardingHeightSubtitle;

  /// No description provided for @onboardingWeightTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your current weight?'**
  String get onboardingWeightTitle;

  /// No description provided for @onboardingWeightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used as a starting point to track your progress.'**
  String get onboardingWeightSubtitle;

  /// No description provided for @onboardingTargetWeightTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your target weight?'**
  String get onboardingTargetWeightTitle;

  /// No description provided for @onboardingTargetWeightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can update your goal anytime.'**
  String get onboardingTargetWeightSubtitle;

  /// No description provided for @onboardingActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your daily activity level?'**
  String get onboardingActivityTitle;

  /// No description provided for @onboardingActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the option closest to your typical week.'**
  String get onboardingActivitySubtitle;

  /// No description provided for @onboardingDietTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you follow a specific diet?'**
  String get onboardingDietTitle;

  /// No description provided for @onboardingDietSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what fits you best.'**
  String get onboardingDietSubtitle;

  /// No description provided for @onboardingMealsTitle.
  ///
  /// In en, this message translates to:
  /// **'How many meals do you usually eat per day?'**
  String get onboardingMealsTitle;

  /// No description provided for @onboardingMealsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your plan will split daily calories across these meals.'**
  String get onboardingMealsSubtitle;

  /// No description provided for @onboardingExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'How often do you exercise?'**
  String get onboardingExerciseTitle;

  /// No description provided for @onboardingExerciseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Average sessions per week.'**
  String get onboardingExerciseSubtitle;

  /// No description provided for @onboardingSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'How long do you usually sleep?'**
  String get onboardingSleepTitle;

  /// No description provided for @onboardingSleepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep supports energy and recovery.'**
  String get onboardingSleepSubtitle;

  /// No description provided for @optGoalLoseDetail.
  ///
  /// In en, this message translates to:
  /// **'Reduce body fat at a sustainable pace'**
  String get optGoalLoseDetail;

  /// No description provided for @optGoalMaintain.
  ///
  /// In en, this message translates to:
  /// **'Maintain weight'**
  String get optGoalMaintain;

  /// No description provided for @optGoalMaintainDetail.
  ///
  /// In en, this message translates to:
  /// **'Eat balanced meals every day'**
  String get optGoalMaintainDetail;

  /// No description provided for @optGoalGainDetail.
  ///
  /// In en, this message translates to:
  /// **'Gain weight and healthy mass'**
  String get optGoalGainDetail;

  /// No description provided for @optRateSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get optRateSlow;

  /// No description provided for @optRateSlowDetail.
  ///
  /// In en, this message translates to:
  /// **'Small adjustments, easy to maintain'**
  String get optRateSlowDetail;

  /// No description provided for @optRateModerate.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get optRateModerate;

  /// No description provided for @optRateModerateDetail.
  ///
  /// In en, this message translates to:
  /// **'Balanced progress and habits'**
  String get optRateModerateDetail;

  /// No description provided for @optRateFast.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get optRateFast;

  /// No description provided for @optRateFastDetail.
  ///
  /// In en, this message translates to:
  /// **'Larger daily adjustment'**
  String get optRateFastDetail;

  /// No description provided for @optSexFemaleDetail.
  ///
  /// In en, this message translates to:
  /// **'Uses female physiological formula'**
  String get optSexFemaleDetail;

  /// No description provided for @optSexMaleDetail.
  ///
  /// In en, this message translates to:
  /// **'Uses male physiological formula'**
  String get optSexMaleDetail;

  /// No description provided for @optActSedentaryDetail.
  ///
  /// In en, this message translates to:
  /// **'Mostly sitting, little exercise'**
  String get optActSedentaryDetail;

  /// No description provided for @optActLightDetail.
  ///
  /// In en, this message translates to:
  /// **'Exercise 1–3 days per week'**
  String get optActLightDetail;

  /// No description provided for @optActModerateDetail.
  ///
  /// In en, this message translates to:
  /// **'Exercise 3–5 days per week'**
  String get optActModerateDetail;

  /// No description provided for @optActActiveDetail.
  ///
  /// In en, this message translates to:
  /// **'Hard exercise 6–7 days per week'**
  String get optActActiveDetail;

  /// No description provided for @optActVeryActiveDetail.
  ///
  /// In en, this message translates to:
  /// **'Physical job and frequent training'**
  String get optActVeryActiveDetail;

  /// No description provided for @optDietNoneDetail.
  ///
  /// In en, this message translates to:
  /// **'I eat a variety of foods'**
  String get optDietNoneDetail;

  /// No description provided for @optDietVegetarianDetail.
  ///
  /// In en, this message translates to:
  /// **'No meat'**
  String get optDietVegetarianDetail;

  /// No description provided for @optDietVeganDetail.
  ///
  /// In en, this message translates to:
  /// **'No animal products'**
  String get optDietVeganDetail;

  /// No description provided for @optDietGlutenFreeDetail.
  ///
  /// In en, this message translates to:
  /// **'Limit wheat and gluten'**
  String get optDietGlutenFreeDetail;

  /// No description provided for @optDietDairyFreeDetail.
  ///
  /// In en, this message translates to:
  /// **'Avoid milk and dairy products'**
  String get optDietDairyFreeDetail;

  /// No description provided for @optMeals2.
  ///
  /// In en, this message translates to:
  /// **'2 meals'**
  String get optMeals2;

  /// No description provided for @optMeals2Detail.
  ///
  /// In en, this message translates to:
  /// **'Larger meals'**
  String get optMeals2Detail;

  /// No description provided for @optMeals3.
  ///
  /// In en, this message translates to:
  /// **'3 meals'**
  String get optMeals3;

  /// No description provided for @optMeals3Detail.
  ///
  /// In en, this message translates to:
  /// **'Breakfast, lunch and dinner'**
  String get optMeals3Detail;

  /// No description provided for @optMeals4.
  ///
  /// In en, this message translates to:
  /// **'4 meals'**
  String get optMeals4;

  /// No description provided for @optMeals4Detail.
  ///
  /// In en, this message translates to:
  /// **'Spread evenly across the day'**
  String get optMeals4Detail;

  /// No description provided for @optMeals5.
  ///
  /// In en, this message translates to:
  /// **'5+ meals'**
  String get optMeals5;

  /// No description provided for @optMeals5Detail.
  ///
  /// In en, this message translates to:
  /// **'Smaller frequent meals'**
  String get optMeals5Detail;

  /// No description provided for @optExNever.
  ///
  /// In en, this message translates to:
  /// **'Rarely'**
  String get optExNever;

  /// No description provided for @optExNeverDetail.
  ///
  /// In en, this message translates to:
  /// **'No fixed routine yet'**
  String get optExNeverDetail;

  /// No description provided for @optEx12.
  ///
  /// In en, this message translates to:
  /// **'1–2 sessions'**
  String get optEx12;

  /// No description provided for @optEx12Detail.
  ///
  /// In en, this message translates to:
  /// **'Occasional workouts'**
  String get optEx12Detail;

  /// No description provided for @optEx34.
  ///
  /// In en, this message translates to:
  /// **'3–4 sessions'**
  String get optEx34;

  /// No description provided for @optEx34Detail.
  ///
  /// In en, this message translates to:
  /// **'Consistent workout routine'**
  String get optEx34Detail;

  /// No description provided for @optEx5Plus.
  ///
  /// In en, this message translates to:
  /// **'5+ sessions'**
  String get optEx5Plus;

  /// No description provided for @optEx5PlusDetail.
  ///
  /// In en, this message translates to:
  /// **'Frequent training'**
  String get optEx5PlusDetail;

  /// No description provided for @optSleepLess6.
  ///
  /// In en, this message translates to:
  /// **'Under 6 hours'**
  String get optSleepLess6;

  /// No description provided for @optSleepLess6Detail.
  ///
  /// In en, this message translates to:
  /// **'Often up late or short sleep'**
  String get optSleepLess6Detail;

  /// No description provided for @optSleep67.
  ///
  /// In en, this message translates to:
  /// **'6–7 hours'**
  String get optSleep67;

  /// No description provided for @optSleep67Detail.
  ///
  /// In en, this message translates to:
  /// **'Moderate sleep duration'**
  String get optSleep67Detail;

  /// No description provided for @optSleep78.
  ///
  /// In en, this message translates to:
  /// **'7–8 hours'**
  String get optSleep78;

  /// No description provided for @optSleep78Detail.
  ///
  /// In en, this message translates to:
  /// **'Most common range'**
  String get optSleep78Detail;

  /// No description provided for @optSleep8Plus.
  ///
  /// In en, this message translates to:
  /// **'Over 8 hours'**
  String get optSleep8Plus;

  /// No description provided for @optSleep8PlusDetail.
  ///
  /// In en, this message translates to:
  /// **'Longer rest duration'**
  String get optSleep8PlusDetail;

  /// No description provided for @planEyebrow.
  ///
  /// In en, this message translates to:
  /// **'YOUR PLAN'**
  String get planEyebrow;

  /// No description provided for @planReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}, your plan is ready'**
  String planReadyTitle(String name);

  /// No description provided for @planGoalPaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{goal} · {rate} pace'**
  String planGoalPaceSubtitle(String goal, String rate);

  /// No description provided for @planEnergyTarget.
  ///
  /// In en, this message translates to:
  /// **'ENERGY TARGET'**
  String get planEnergyTarget;

  /// No description provided for @planNutritionTarget.
  ///
  /// In en, this message translates to:
  /// **'NUTRITION TARGET'**
  String get planNutritionTarget;

  /// No description provided for @planMealSplitTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested meal split'**
  String get planMealSplitTitle;

  /// No description provided for @morningSnack.
  ///
  /// In en, this message translates to:
  /// **'Morning snack'**
  String get morningSnack;

  /// No description provided for @afternoonSnack.
  ///
  /// In en, this message translates to:
  /// **'Afternoon snack'**
  String get afternoonSnack;

  /// No description provided for @planSafetyMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Your daily target was kept at maintenance calories to protect your health.'**
  String get planSafetyMaintenance;

  /// No description provided for @planSafetyFloor.
  ///
  /// In en, this message translates to:
  /// **'Your target was kept at the safe minimum ({calories} kcal/day) to avoid excessive deficit.'**
  String planSafetyFloor(int calories);

  /// No description provided for @planDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is an initial estimate. Adjust based on how you feel and professional advice when needed.'**
  String get planDisclaimer;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @signInSaveHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your profile and sync your diary.'**
  String get signInSaveHint;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @foodDiary.
  ///
  /// In en, this message translates to:
  /// **'Food diary'**
  String get foodDiary;

  /// No description provided for @foodsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} foods'**
  String foodsCount(int count);

  /// No description provided for @noFoodToday.
  ///
  /// In en, this message translates to:
  /// **'No food logged today yet'**
  String get noFoodToday;

  /// No description provided for @noFoodThisDay.
  ///
  /// In en, this message translates to:
  /// **'No food logged on this day'**
  String get noFoodThisDay;

  /// No description provided for @tapPlusFirstMeal.
  ///
  /// In en, this message translates to:
  /// **'Tap + in Nutrition to log your first meal.'**
  String get tapPlusFirstMeal;

  /// No description provided for @couldNotDeleteMeal.
  ///
  /// In en, this message translates to:
  /// **'Could not delete meal. Check your connection and try again.'**
  String get couldNotDeleteMeal;

  /// No description provided for @chooseDiaryDate.
  ///
  /// In en, this message translates to:
  /// **'Choose diary date'**
  String get chooseDiaryDate;

  /// No description provided for @openMealTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open {meal}'**
  String openMealTooltip(String meal);

  /// No description provided for @addMealTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add food to {meal}'**
  String addMealTooltip(String meal);

  /// No description provided for @measurements.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get measurements;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @weightGoal.
  ///
  /// In en, this message translates to:
  /// **'Weight goal'**
  String get weightGoal;

  /// No description provided for @dailyTargetAdjustsWeight.
  ///
  /// In en, this message translates to:
  /// **'Daily target adjusts with weight'**
  String get dailyTargetAdjustsWeight;

  /// No description provided for @decreaseWeightTooltip.
  ///
  /// In en, this message translates to:
  /// **'Decrease weight by 0.1 kg'**
  String get decreaseWeightTooltip;

  /// No description provided for @increaseWeightTooltip.
  ///
  /// In en, this message translates to:
  /// **'Increase weight by 0.1 kg'**
  String get increaseWeightTooltip;

  /// No description provided for @fasting.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get fasting;

  /// No description provided for @fastingPromoDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage your fasting routine · plan and track your fasts.'**
  String get fastingPromoDesc;

  /// No description provided for @goToFasting.
  ///
  /// In en, this message translates to:
  /// **'Go to Fasting'**
  String get goToFasting;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @waterCupSemantic.
  ///
  /// In en, this message translates to:
  /// **'Water cup {index} of {total}'**
  String waterCupSemantic(int index, int total);

  /// No description provided for @activities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get activities;

  /// No description provided for @kcalBurned.
  ///
  /// In en, this message translates to:
  /// **'kcal burned'**
  String get kcalBurned;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @trackStepsManually.
  ///
  /// In en, this message translates to:
  /// **'Track steps manually'**
  String get trackStepsManually;

  /// No description provided for @healthConnectDenied.
  ///
  /// In en, this message translates to:
  /// **'Health Connect permission was not granted.'**
  String get healthConnectDenied;

  /// No description provided for @healthConnectSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced {steps} steps from Health Connect.'**
  String healthConnectSynced(int steps);

  /// No description provided for @healthConnectSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Install and set up Health Connect, then connect apps such as Samsung Health inside it.'**
  String get healthConnectSetupHint;

  /// No description provided for @addActivity.
  ///
  /// In en, this message translates to:
  /// **'Add activity'**
  String get addActivity;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @searchActivities.
  ///
  /// In en, this message translates to:
  /// **'Search activities'**
  String get searchActivities;

  /// No description provided for @addPersonalActivity.
  ///
  /// In en, this message translates to:
  /// **'Add personal activity'**
  String get addPersonalActivity;

  /// No description provided for @activityName.
  ///
  /// In en, this message translates to:
  /// **'Activity name'**
  String get activityName;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @howWasYourDay.
  ///
  /// In en, this message translates to:
  /// **'How was your day?'**
  String get howWasYourDay;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add Note'**
  String get addNote;

  /// No description provided for @addANote.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get addANote;

  /// No description provided for @saveNote.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get saveNote;

  /// No description provided for @trackFeelings.
  ///
  /// In en, this message translates to:
  /// **'Track your health & feelings'**
  String get trackFeelings;

  /// No description provided for @mood1.
  ///
  /// In en, this message translates to:
  /// **'Not great'**
  String get mood1;

  /// No description provided for @mood2.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get mood2;

  /// No description provided for @mood3.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get mood3;

  /// No description provided for @mood4.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get mood4;

  /// No description provided for @mood5.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get mood5;

  /// No description provided for @deleteMealTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete food?'**
  String get deleteMealTitle;

  /// No description provided for @deleteMealConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove “{name}” from your diary?'**
  String deleteMealConfirm(String name);

  /// No description provided for @cameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Scanner'**
  String get cameraTitle;

  /// No description provided for @cameraNoDevice.
  ///
  /// In en, this message translates to:
  /// **'No camera found on this device.'**
  String get cameraNoDevice;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'YakurtLife needs Camera permission. Please enable it in your device Settings.'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the camera on this device.'**
  String get cameraOpenFailed;

  /// No description provided for @cameraOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening camera…'**
  String get cameraOpening;

  /// No description provided for @cameraNotReady.
  ///
  /// In en, this message translates to:
  /// **'Camera is not ready yet. Please try again in a moment.'**
  String get cameraNotReady;

  /// No description provided for @cameraCaptureFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not take the photo. Please try again.'**
  String get cameraCaptureFailed;

  /// No description provided for @cameraGalleryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open photo library. Check permissions in Settings.'**
  String get cameraGalleryFailed;

  /// No description provided for @cameraEmptyConverted.
  ///
  /// In en, this message translates to:
  /// **'The processed image is empty. Please capture or choose another photo.'**
  String get cameraEmptyConverted;

  /// No description provided for @cameraUnsupportedImage.
  ///
  /// In en, this message translates to:
  /// **'Could not process this image. Choose JPEG, PNG, or WebP, or capture directly in YakurtLife.'**
  String get cameraUnsupportedImage;

  /// No description provided for @cameraFrameHint.
  ///
  /// In en, this message translates to:
  /// **'Place your meal inside the frame and tap capture'**
  String get cameraFrameHint;

  /// No description provided for @cameraAiNote.
  ///
  /// In en, this message translates to:
  /// **'Photos are sent to AI to estimate nutrition'**
  String get cameraAiNote;

  /// No description provided for @cameraGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get cameraGallery;

  /// No description provided for @cameraTips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get cameraTips;

  /// No description provided for @cameraAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing…'**
  String get cameraAnalyzing;

  /// No description provided for @cameraPreparingImage.
  ///
  /// In en, this message translates to:
  /// **'Preparing image…'**
  String get cameraPreparingImage;

  /// No description provided for @cameraCalculating.
  ///
  /// In en, this message translates to:
  /// **'Estimating calories and nutrition…'**
  String get cameraCalculating;

  /// No description provided for @upgradePro.
  ///
  /// In en, this message translates to:
  /// **'Get Pro'**
  String get upgradePro;

  /// No description provided for @cameraTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tips for best results'**
  String get cameraTipsTitle;

  /// No description provided for @cameraTip1.
  ///
  /// In en, this message translates to:
  /// **'Shoot from above so the entire dish is visible'**
  String get cameraTip1;

  /// No description provided for @cameraTip2.
  ///
  /// In en, this message translates to:
  /// **'Use good lighting and avoid strong backlight'**
  String get cameraTip2;

  /// No description provided for @cameraTip3.
  ///
  /// In en, this message translates to:
  /// **'Include a size reference (bottle cap, hand) to help estimate portions'**
  String get cameraTip3;

  /// No description provided for @cameraTip4.
  ///
  /// In en, this message translates to:
  /// **'Focus on one main dish per photo'**
  String get cameraTip4;

  /// No description provided for @cameraTip5.
  ///
  /// In en, this message translates to:
  /// **'Avoid shooting through glass or packaging that hides the food'**
  String get cameraTip5;

  /// No description provided for @cameraTip6.
  ///
  /// In en, this message translates to:
  /// **'Move closer for smaller items so AI can see details clearly'**
  String get cameraTip6;

  /// No description provided for @analysisBadge.
  ///
  /// In en, this message translates to:
  /// **'ANALYSIS RESULT'**
  String get analysisBadge;

  /// No description provided for @editResultTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit result'**
  String get editResultTooltip;

  /// No description provided for @mealSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'MEAL'**
  String get mealSectionLabel;

  /// No description provided for @nutritionInfo.
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts'**
  String get nutritionInfo;

  /// No description provided for @resultDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Nutrition estimates may vary. You can edit values before saving.'**
  String get resultDisclaimer;

  /// No description provided for @savedToDiary.
  ///
  /// In en, this message translates to:
  /// **'Saved to diary'**
  String get savedToDiary;

  /// No description provided for @savingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get savingEllipsis;

  /// No description provided for @saveToDiary.
  ///
  /// In en, this message translates to:
  /// **'Save to diary'**
  String get saveToDiary;

  /// No description provided for @mealSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Saved {name} to diary.'**
  String mealSavedToast(String name);

  /// No description provided for @shareAnalysisFooter.
  ///
  /// In en, this message translates to:
  /// **'Nutrition estimate · YakurtLife'**
  String get shareAnalysisFooter;

  /// No description provided for @sharePrepareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare the share image.'**
  String get sharePrepareFailed;

  /// No description provided for @feedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks — your feedback helps improve food estimates.'**
  String get feedbackThanks;

  /// No description provided for @feedbackQuestion.
  ///
  /// In en, this message translates to:
  /// **'Was this estimate accurate?'**
  String get feedbackQuestion;

  /// No description provided for @needsCorrection.
  ///
  /// In en, this message translates to:
  /// **'Needs correction'**
  String get needsCorrection;

  /// No description provided for @whatWasWrong.
  ///
  /// In en, this message translates to:
  /// **'What was wrong?'**
  String get whatWasWrong;

  /// No description provided for @reasonWrongFood.
  ///
  /// In en, this message translates to:
  /// **'Wrong food'**
  String get reasonWrongFood;

  /// No description provided for @reasonPortion.
  ///
  /// In en, this message translates to:
  /// **'Portion size'**
  String get reasonPortion;

  /// No description provided for @reasonNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition values'**
  String get reasonNutrition;

  /// No description provided for @feedbackSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send feedback.'**
  String get feedbackSendFailed;

  /// No description provided for @editEstimateTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit estimate'**
  String get editEstimateTitle;

  /// No description provided for @foodNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Food name'**
  String get foodNameLabel;

  /// No description provided for @servingLabel.
  ///
  /// In en, this message translates to:
  /// **'Serving'**
  String get servingLabel;

  /// No description provided for @editValidationError.
  ///
  /// In en, this message translates to:
  /// **'Please check the food name, serving, and nutrition values.'**
  String get editValidationError;

  /// No description provided for @searchFoodOnline.
  ///
  /// In en, this message translates to:
  /// **'Search food online'**
  String get searchFoodOnline;

  /// No description provided for @foodsHeading.
  ///
  /// In en, this message translates to:
  /// **'Foods'**
  String get foodsHeading;

  /// No description provided for @onlineResults.
  ///
  /// In en, this message translates to:
  /// **'Online results'**
  String get onlineResults;

  /// No description provided for @noFoodFound.
  ///
  /// In en, this message translates to:
  /// **'No food found. Try an English name or enter manually.'**
  String get noFoodFound;

  /// No description provided for @barcodeLookupTitle.
  ///
  /// In en, this message translates to:
  /// **'Barcode lookup'**
  String get barcodeLookupTitle;

  /// No description provided for @barcodeInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Enter barcode number'**
  String get barcodeInputLabel;

  /// No description provided for @lookupAction.
  ///
  /// In en, this message translates to:
  /// **'Look up'**
  String get lookupAction;

  /// No description provided for @barcodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'No product found with this barcode.'**
  String get barcodeNotFound;

  /// No description provided for @nutritionPer100g.
  ///
  /// In en, this message translates to:
  /// **'Estimated nutrition per 100 g'**
  String get nutritionPer100g;

  /// No description provided for @servingRangeError.
  ///
  /// In en, this message translates to:
  /// **'Enter a serving between 1 and 3000 g.'**
  String get servingRangeError;

  /// No description provided for @addToDiary.
  ///
  /// In en, this message translates to:
  /// **'Add to diary'**
  String get addToDiary;

  /// No description provided for @addedToMealToast.
  ///
  /// In en, this message translates to:
  /// **'Added {food} to {meal}'**
  String addedToMealToast(String food, String meal);

  /// No description provided for @voiceInputTip.
  ///
  /// In en, this message translates to:
  /// **'Tap the search bar and use your keyboard microphone to dictate.'**
  String get voiceInputTip;

  /// No description provided for @fastingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your eating and fasting windows'**
  String get fastingSubtitle;

  /// No description provided for @fastingActiveBadge.
  ///
  /// In en, this message translates to:
  /// **'FASTING NOW'**
  String get fastingActiveBadge;

  /// No description provided for @fastingPlanBadge.
  ///
  /// In en, this message translates to:
  /// **'TODAY’S PLAN'**
  String get fastingPlanBadge;

  /// No description provided for @fastedLabel.
  ///
  /// In en, this message translates to:
  /// **'fasted'**
  String get fastedLabel;

  /// No description provided for @fastingHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'fasting hours'**
  String get fastingHoursLabel;

  /// No description provided for @fastingWindowActive.
  ///
  /// In en, this message translates to:
  /// **'Started {start}  ·  Estimated end {end}'**
  String fastingWindowActive(String start, String end);

  /// No description provided for @fastingScheduleInfo.
  ///
  /// In en, this message translates to:
  /// **'Schedule {fast}:{eat}  ·  Fast {fast}h, eat {eat}h'**
  String fastingScheduleInfo(int fast, int eat);

  /// No description provided for @fastingSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Saved {duration} fasting session'**
  String fastingSavedToast(String duration);

  /// No description provided for @endFasting.
  ///
  /// In en, this message translates to:
  /// **'End fasting'**
  String get endFasting;

  /// No description provided for @startFasting.
  ///
  /// In en, this message translates to:
  /// **'Start fasting'**
  String get startFasting;

  /// No description provided for @chooseFastingSchedule.
  ///
  /// In en, this message translates to:
  /// **'Choose fasting schedule'**
  String get chooseFastingSchedule;

  /// No description provided for @fastingExampleHint.
  ///
  /// In en, this message translates to:
  /// **'For example, 16:8 means fasting for 16 hours and eating within an 8-hour window.'**
  String get fastingExampleHint;

  /// No description provided for @fastingHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Completed sessions will appear here.'**
  String get fastingHistoryEmpty;

  /// No description provided for @fastingTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Start gently'**
  String get fastingTipTitle;

  /// No description provided for @fastingTipBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a window that fits your daily routine. Stop anytime if you feel unwell.'**
  String get fastingTipBody;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get chooseDate;

  /// No description provided for @activeDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeDaysLabel;

  /// No description provided for @activeDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String activeDaysCount(int count);

  /// No description provided for @greenDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Green Days'**
  String get greenDaysLabel;

  /// No description provided for @shareSuccess.
  ///
  /// In en, this message translates to:
  /// **'Share Your Success'**
  String get shareSuccess;

  /// No description provided for @noMealsRecordedDay.
  ///
  /// In en, this message translates to:
  /// **'No meals recorded for this day.'**
  String get noMealsRecordedDay;

  /// No description provided for @viewDayDetails.
  ///
  /// In en, this message translates to:
  /// **'View day details'**
  String get viewDayDetails;

  /// No description provided for @noMealsForSlot.
  ///
  /// In en, this message translates to:
  /// **'No food logged for this meal yet.'**
  String get noMealsForSlot;

  /// No description provided for @trackNow.
  ///
  /// In en, this message translates to:
  /// **'Track now'**
  String get trackNow;

  /// No description provided for @addMore.
  ///
  /// In en, this message translates to:
  /// **'Add more'**
  String get addMore;

  /// No description provided for @shareToApps.
  ///
  /// In en, this message translates to:
  /// **'Share to Locket / apps'**
  String get shareToApps;

  /// No description provided for @activityCaloriesBurned.
  ///
  /// In en, this message translates to:
  /// **'Activity calories burned'**
  String get activityCaloriesBurned;

  /// No description provided for @remainingCalories.
  ///
  /// In en, this message translates to:
  /// **'Remaining calories'**
  String get remainingCalories;

  /// No description provided for @noNutritionDataDay.
  ///
  /// In en, this message translates to:
  /// **'No nutrition data for this day yet.'**
  String get noNutritionDataDay;

  /// No description provided for @noFoodLoggedYet.
  ///
  /// In en, this message translates to:
  /// **'No food logged yet.'**
  String get noFoodLoggedYet;

  /// No description provided for @editServing.
  ///
  /// In en, this message translates to:
  /// **'Edit serving'**
  String get editServing;

  /// No description provided for @editServingHint.
  ///
  /// In en, this message translates to:
  /// **'Adjust the amount. Calories and macros scale with it.'**
  String get editServingHint;

  /// No description provided for @approximateWeight.
  ///
  /// In en, this message translates to:
  /// **'Approximate weight'**
  String get approximateWeight;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @servingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the serving change.'**
  String get servingSaveFailed;

  /// No description provided for @unitEggs.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get unitEggs;

  /// No description provided for @unitPieces.
  ///
  /// In en, this message translates to:
  /// **'Pieces'**
  String get unitPieces;

  /// No description provided for @unitCup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get unitCup;

  /// No description provided for @unitTbsp.
  ///
  /// In en, this message translates to:
  /// **'Tablespoons'**
  String get unitTbsp;

  /// No description provided for @unitTsp.
  ///
  /// In en, this message translates to:
  /// **'Teaspoons'**
  String get unitTsp;

  /// No description provided for @streakAndDiamonds.
  ///
  /// In en, this message translates to:
  /// **'Streak & diamonds'**
  String get streakAndDiamonds;

  /// No description provided for @yourNextMilestone.
  ///
  /// In en, this message translates to:
  /// **'Your next milestone'**
  String get yourNextMilestone;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @todaysDiamondChests.
  ///
  /// In en, this message translates to:
  /// **'Today’s diamond chests'**
  String get todaysDiamondChests;

  /// No description provided for @chestsHint.
  ///
  /// In en, this message translates to:
  /// **'Log breakfast, lunch or dinner to unlock a chest. Claim it to save your diamonds.'**
  String get chestsHint;

  /// No description provided for @chestClaimedToast.
  ///
  /// In en, this message translates to:
  /// **'5 diamonds added to your shop balance!'**
  String get chestClaimedToast;

  /// No description provided for @streakShop.
  ///
  /// In en, this message translates to:
  /// **'Streak shop'**
  String get streakShop;

  /// No description provided for @shieldAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Streak shield added to your inventory.'**
  String get shieldAddedToast;

  /// No description provided for @shieldLimitToast.
  ///
  /// In en, this message translates to:
  /// **'You can keep up to 2 shields.'**
  String get shieldLimitToast;

  /// No description provided for @shieldNeedDiamondsToast.
  ///
  /// In en, this message translates to:
  /// **'You need 60 diamonds to get a shield.'**
  String get shieldNeedDiamondsToast;

  /// No description provided for @rewardsSyncNote.
  ///
  /// In en, this message translates to:
  /// **'Rewards are synced to your account. A shield protects one missed day and is used automatically.'**
  String get rewardsSyncNote;

  /// No description provided for @chestMorningTitle.
  ///
  /// In en, this message translates to:
  /// **'Morning Boost Chest'**
  String get chestMorningTitle;

  /// No description provided for @chestMorningSub.
  ///
  /// In en, this message translates to:
  /// **'Log breakfast to unlock.'**
  String get chestMorningSub;

  /// No description provided for @chestMiddayTitle.
  ///
  /// In en, this message translates to:
  /// **'Midday Balance Chest'**
  String get chestMiddayTitle;

  /// No description provided for @chestMiddaySub.
  ///
  /// In en, this message translates to:
  /// **'Log lunch or a snack to unlock.'**
  String get chestMiddaySub;

  /// No description provided for @chestEveningTitle.
  ///
  /// In en, this message translates to:
  /// **'Evening Energy Chest'**
  String get chestEveningTitle;

  /// No description provided for @chestEveningSub.
  ///
  /// In en, this message translates to:
  /// **'Log dinner to unlock.'**
  String get chestEveningSub;

  /// No description provided for @dayStreak.
  ///
  /// In en, this message translates to:
  /// **'day streak'**
  String get dayStreak;

  /// No description provided for @loggedTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'You logged food today — keep it going!'**
  String get loggedTodayTitle;

  /// No description provided for @trackFoodStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Track a food to keep your streak alive!'**
  String get trackFoodStreakTitle;

  /// No description provided for @loggedTodaySub.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow for another flame.'**
  String get loggedTodaySub;

  /// No description provided for @trackFoodStreakSub.
  ///
  /// In en, this message translates to:
  /// **'One food entry a day keeps your flame glowing.'**
  String get trackFoodStreakSub;

  /// No description provided for @longestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get longestStreak;

  /// No description provided for @milestoneDays.
  ///
  /// In en, this message translates to:
  /// **'{target} day milestone'**
  String milestoneDays(int target);

  /// No description provided for @reachTargetEarn.
  ///
  /// In en, this message translates to:
  /// **'Reach {target} days to earn {reward} diamonds'**
  String reachTargetEarn(int target, int reward);

  /// No description provided for @claimed5Diamonds.
  ///
  /// In en, this message translates to:
  /// **'Claimed · 5 diamonds'**
  String get claimed5Diamonds;

  /// No description provided for @claim5Diamonds.
  ///
  /// In en, this message translates to:
  /// **'Claim 5 diamonds'**
  String get claim5Diamonds;

  /// No description provided for @collected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get collected;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @streakShield.
  ///
  /// In en, this message translates to:
  /// **'Streak shield'**
  String get streakShield;

  /// No description provided for @streakShieldDesc.
  ///
  /// In en, this message translates to:
  /// **'Protect your streak through one missed day.'**
  String get streakShieldDesc;

  /// No description provided for @owned.
  ///
  /// In en, this message translates to:
  /// **'Owned'**
  String get owned;

  /// No description provided for @getAction.
  ///
  /// In en, this message translates to:
  /// **'Get'**
  String get getAction;

  /// No description provided for @accountAndGoals.
  ///
  /// In en, this message translates to:
  /// **'Account & goals'**
  String get accountAndGoals;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @weightProgress.
  ///
  /// In en, this message translates to:
  /// **'Weight progress'**
  String get weightProgress;

  /// No description provided for @addFirstWeight.
  ///
  /// In en, this message translates to:
  /// **'Add your first weight to follow progress'**
  String get addFirstWeight;

  /// No description provided for @entries.
  ///
  /// In en, this message translates to:
  /// **'entries'**
  String get entries;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @weightSavedDevice.
  ///
  /// In en, this message translates to:
  /// **'Weight is saved on this device.'**
  String get weightSavedDevice;

  /// No description provided for @dailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get dailyGoal;

  /// No description provided for @nutritionGoals.
  ///
  /// In en, this message translates to:
  /// **'Nutrition goals'**
  String get nutritionGoals;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @aboutYakurtLife.
  ///
  /// In en, this message translates to:
  /// **'About YakurtLife'**
  String get aboutYakurtLife;

  /// No description provided for @yourNutritionCompanion.
  ///
  /// In en, this message translates to:
  /// **'Your nutrition companion'**
  String get yourNutritionCompanion;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Sign out on this device'**
  String get signOutOnDevice;

  /// No description provided for @updateWeight.
  ///
  /// In en, this message translates to:
  /// **'Update weight'**
  String get updateWeight;

  /// No description provided for @calorieGoal.
  ///
  /// In en, this message translates to:
  /// **'Calorie goal'**
  String get calorieGoal;

  /// No description provided for @dailyCalories.
  ///
  /// In en, this message translates to:
  /// **'Daily calories'**
  String get dailyCalories;

  /// No description provided for @signOutQuestion.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutQuestion;

  /// No description provided for @signOutReenterHint.
  ///
  /// In en, this message translates to:
  /// **'You can sign in again with Google any time.'**
  String get signOutReenterHint;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// No description provided for @adminCenter.
  ///
  /// In en, this message translates to:
  /// **'Admin Center'**
  String get adminCenter;

  /// No description provided for @adminCenterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage users and review product metrics'**
  String get adminCenterSubtitle;

  /// No description provided for @buddyTitle.
  ///
  /// In en, this message translates to:
  /// **'Build healthy habits together'**
  String get buddyTitle;

  /// No description provided for @buddySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend to follow your goals'**
  String get buddySubtitle;

  /// No description provided for @inviteCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite copied'**
  String get inviteCopied;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @inviteShareMessage.
  ///
  /// In en, this message translates to:
  /// **'Track your nutrition with me on YakurtLife!'**
  String get inviteShareMessage;

  /// No description provided for @yakurtLifeAccount.
  ///
  /// In en, this message translates to:
  /// **'YakurtLife account'**
  String get yakurtLifeAccount;

  /// No description provided for @googleConnected.
  ///
  /// In en, this message translates to:
  /// **'Google connected'**
  String get googleConnected;

  /// No description provided for @energy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energy;

  /// No description provided for @foodsLogged.
  ///
  /// In en, this message translates to:
  /// **'Foods logged'**
  String get foodsLogged;

  /// No description provided for @kcalToday.
  ///
  /// In en, this message translates to:
  /// **'Kcal today'**
  String get kcalToday;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsMyGoals.
  ///
  /// In en, this message translates to:
  /// **'My goals'**
  String get settingsMyGoals;

  /// No description provided for @settingsDiaryWater.
  ///
  /// In en, this message translates to:
  /// **'Diary & Water Tracker'**
  String get settingsDiaryWater;

  /// No description provided for @settingsReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// No description provided for @settingsUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get settingsUnits;

  /// No description provided for @settingsFoodCountry.
  ///
  /// In en, this message translates to:
  /// **'Food Database Country'**
  String get settingsFoodCountry;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsHelpFaq.
  ///
  /// In en, this message translates to:
  /// **'Help & FAQ'**
  String get settingsHelpFaq;

  /// No description provided for @needHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get needHelp;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support at support@yakurtlife.com.'**
  String get contactSupport;

  /// No description provided for @friendlyCompanion.
  ///
  /// In en, this message translates to:
  /// **'Your friendly nutrition companion.'**
  String get friendlyCompanion;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userId;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @manageProPlan.
  ///
  /// In en, this message translates to:
  /// **'Manage your YakurtLife Pro plan'**
  String get manageProPlan;

  /// No description provided for @resetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove tracked data and start again'**
  String get resetSubtitle;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logOutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of this account on this device'**
  String get logOutSubtitle;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove your account and data'**
  String get deleteAccountSubtitle;

  /// No description provided for @resetAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset account data?'**
  String get resetAccountTitle;

  /// No description provided for @resetAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes your profile, meal diary, weight history, rewards, and scan usage. Your account and subscription stay active.'**
  String get resetAccountMessage;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes the account and all its data.'**
  String get deleteAccountMessage;

  /// No description provided for @uploadProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload profile photo'**
  String get uploadProfilePhoto;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @sex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sex;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @preferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get preferNotToSay;

  /// No description provided for @dietaryPreference.
  ///
  /// In en, this message translates to:
  /// **'Dietary Preference'**
  String get dietaryPreference;

  /// No description provided for @noPreference.
  ///
  /// In en, this message translates to:
  /// **'No preference'**
  String get noPreference;

  /// No description provided for @vegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get vegetarian;

  /// No description provided for @vegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get vegan;

  /// No description provided for @glutenFree.
  ///
  /// In en, this message translates to:
  /// **'Gluten free'**
  String get glutenFree;

  /// No description provided for @dairyFree.
  ///
  /// In en, this message translates to:
  /// **'Dairy free'**
  String get dairyFree;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @loseWeight.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get loseWeight;

  /// No description provided for @eatHealthier.
  ///
  /// In en, this message translates to:
  /// **'Eat healthier'**
  String get eatHealthier;

  /// No description provided for @gainWeight.
  ///
  /// In en, this message translates to:
  /// **'Gain weight'**
  String get gainWeight;

  /// No description provided for @buildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get buildMuscle;

  /// No description provided for @startingWeight.
  ///
  /// In en, this message translates to:
  /// **'Starting weight'**
  String get startingWeight;

  /// No description provided for @goalWeight.
  ///
  /// In en, this message translates to:
  /// **'Goal weight'**
  String get goalWeight;

  /// No description provided for @activityLevel.
  ///
  /// In en, this message translates to:
  /// **'Activity level'**
  String get activityLevel;

  /// No description provided for @sedentary.
  ///
  /// In en, this message translates to:
  /// **'Sedentary'**
  String get sedentary;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @moderate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get moderate;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @veryActive.
  ///
  /// In en, this message translates to:
  /// **'Very active'**
  String get veryActive;

  /// No description provided for @weeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal'**
  String get weeklyGoal;

  /// No description provided for @slowAndSteady.
  ///
  /// In en, this message translates to:
  /// **'Slow and steady'**
  String get slowAndSteady;

  /// No description provided for @balanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get balanced;

  /// No description provided for @ambitious.
  ///
  /// In en, this message translates to:
  /// **'Ambitious'**
  String get ambitious;

  /// No description provided for @stepsLabel.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get stepsLabel;

  /// No description provided for @dailyCalorieGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily calorie goal'**
  String get dailyCalorieGoal;

  /// No description provided for @waterGoal.
  ///
  /// In en, this message translates to:
  /// **'Water goal'**
  String get waterGoal;

  /// No description provided for @waterGoalSub.
  ///
  /// In en, this message translates to:
  /// **'Change your daily hydration target'**
  String get waterGoalSub;

  /// No description provided for @diarySub.
  ///
  /// In en, this message translates to:
  /// **'Meal history and daily nutrition totals'**
  String get diarySub;

  /// No description provided for @waterGoalMl.
  ///
  /// In en, this message translates to:
  /// **'Water goal (ml)'**
  String get waterGoalMl;

  /// No description provided for @waterGoalOz.
  ///
  /// In en, this message translates to:
  /// **'Water goal (fl oz)'**
  String get waterGoalOz;

  /// No description provided for @remindersEnabled.
  ///
  /// In en, this message translates to:
  /// **'Reminders enabled'**
  String get remindersEnabled;

  /// No description provided for @remindersMealsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the meals you want to remember'**
  String get remindersMealsHint;

  /// No description provided for @reminderSchedule.
  ///
  /// In en, this message translates to:
  /// **'Reminder schedule'**
  String get reminderSchedule;

  /// No description provided for @reminderNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Notification scheduling is not enabled in this app build yet.'**
  String get reminderNotEnabled;

  /// No description provided for @unitsMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric · kg, cm, ml'**
  String get unitsMetric;

  /// No description provided for @unitsImperial.
  ///
  /// In en, this message translates to:
  /// **'Imperial · lb, in, fl oz'**
  String get unitsImperial;

  /// No description provided for @chooseRecipeCountry.
  ///
  /// In en, this message translates to:
  /// **'Choose the recipe database country used in Discover.'**
  String get chooseRecipeCountry;

  /// No description provided for @completeProfileFirst.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile first.'**
  String get completeProfileFirst;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get profileSaved;

  /// No description provided for @welcomeToRecipes.
  ///
  /// In en, this message translates to:
  /// **'Welcome to recipes!'**
  String get welcomeToRecipes;

  /// No description provided for @recipesIntro1.
  ///
  /// In en, this message translates to:
  /// **'Transform your cooking experience into a delightful and rewarding adventure.'**
  String get recipesIntro1;

  /// No description provided for @recipesIntro2.
  ///
  /// In en, this message translates to:
  /// **'Let’s start by answering a few quick questions about your cooking habits and preferences.'**
  String get recipesIntro2;

  /// No description provided for @showMeRecipes.
  ///
  /// In en, this message translates to:
  /// **'Show me recipes'**
  String get showMeRecipes;

  /// No description provided for @cookingLevelQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is your cooking level?'**
  String get cookingLevelQuestion;

  /// No description provided for @cookingTimeQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much time do you have?'**
  String get cookingTimeQuestion;

  /// No description provided for @foodPrefQuestion.
  ///
  /// In en, this message translates to:
  /// **'What kind of food do you prefer?'**
  String get foodPrefQuestion;

  /// No description provided for @canChangePrefsAnytime.
  ///
  /// In en, this message translates to:
  /// **'You can change these preferences any time.'**
  String get canChangePrefsAnytime;

  /// No description provided for @wizardBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get wizardBeginner;

  /// No description provided for @wizardBeginnerSub.
  ///
  /// In en, this message translates to:
  /// **'I am learning the basics'**
  String get wizardBeginnerSub;

  /// No description provided for @wizardHomeCook.
  ///
  /// In en, this message translates to:
  /// **'Home cook'**
  String get wizardHomeCook;

  /// No description provided for @wizardHomeCookSub.
  ///
  /// In en, this message translates to:
  /// **'I cook familiar meals'**
  String get wizardHomeCookSub;

  /// No description provided for @wizardConfident.
  ///
  /// In en, this message translates to:
  /// **'Confident'**
  String get wizardConfident;

  /// No description provided for @wizardConfidentSub.
  ///
  /// In en, this message translates to:
  /// **'I enjoy trying new techniques'**
  String get wizardConfidentSub;

  /// No description provided for @wizardUnder20.
  ///
  /// In en, this message translates to:
  /// **'Under 20 min'**
  String get wizardUnder20;

  /// No description provided for @wizardUnder20Sub.
  ///
  /// In en, this message translates to:
  /// **'Quick recipes'**
  String get wizardUnder20Sub;

  /// No description provided for @wizardUnder45.
  ///
  /// In en, this message translates to:
  /// **'Under 45 min'**
  String get wizardUnder45;

  /// No description provided for @wizardUnder45Sub.
  ///
  /// In en, this message translates to:
  /// **'A little more time'**
  String get wizardUnder45Sub;

  /// No description provided for @wizardAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get wizardAnyTime;

  /// No description provided for @wizardAnyTimeSub.
  ///
  /// In en, this message translates to:
  /// **'No time limit'**
  String get wizardAnyTimeSub;

  /// No description provided for @wizardShowAllSub.
  ///
  /// In en, this message translates to:
  /// **'Show all recipes'**
  String get wizardShowAllSub;

  /// No description provided for @wizardPlantForwardSub.
  ///
  /// In en, this message translates to:
  /// **'Plant-forward ideas'**
  String get wizardPlantForwardSub;

  /// No description provided for @wizardPlantBasedSub.
  ///
  /// In en, this message translates to:
  /// **'Plant-based recipes'**
  String get wizardPlantBasedSub;

  /// No description provided for @filterRecipes.
  ///
  /// In en, this message translates to:
  /// **'Filter recipes'**
  String get filterRecipes;

  /// No description provided for @filterMetadataNote.
  ///
  /// In en, this message translates to:
  /// **'Filters match available recipe titles, categories, and ingredients.'**
  String get filterMetadataNote;

  /// No description provided for @seeRecipesCount.
  ///
  /// In en, this message translates to:
  /// **'See {count} recipes'**
  String seeRecipesCount(int count);

  /// No description provided for @groceryList.
  ///
  /// In en, this message translates to:
  /// **'Grocery list'**
  String get groceryList;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @emptyGroceryHint.
  ///
  /// In en, this message translates to:
  /// **'Add ingredients from a recipe to see them here.'**
  String get emptyGroceryHint;

  /// No description provided for @itemsCheckedCount.
  ///
  /// In en, this message translates to:
  /// **'{checked} of {total} items checked'**
  String itemsCheckedCount(int checked, int total);

  /// No description provided for @removeItem.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get removeItem;

  /// No description provided for @finishShopping.
  ///
  /// In en, this message translates to:
  /// **'Finish shopping · remove checked'**
  String get finishShopping;

  /// No description provided for @searchRecipesHint.
  ///
  /// In en, this message translates to:
  /// **'Search recipes around the world'**
  String get searchRecipesHint;

  /// No description provided for @findRecipesFromPhoto.
  ///
  /// In en, this message translates to:
  /// **'Find recipes from an ingredient photo'**
  String get findRecipesFromPhoto;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @myFavorites.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get myFavorites;

  /// No description provided for @popularCategories.
  ///
  /// In en, this message translates to:
  /// **'Popular Categories'**
  String get popularCategories;

  /// No description provided for @exploreByCountry.
  ///
  /// In en, this message translates to:
  /// **'Explore by country'**
  String get exploreByCountry;

  /// No description provided for @recipeDatabaseLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipe database: {country}'**
  String recipeDatabaseLabel(String country);

  /// No description provided for @recipesFromCountry.
  ///
  /// In en, this message translates to:
  /// **'Recipes from {country}'**
  String recipesFromCountry(String country);

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'Search results'**
  String get searchResults;

  /// No description provided for @noFavoriteRecipes.
  ///
  /// In en, this message translates to:
  /// **'No favorite recipes yet.'**
  String get noFavoriteRecipes;

  /// No description provided for @noRecipesFound.
  ///
  /// In en, this message translates to:
  /// **'No recipes found.'**
  String get noRecipesFound;

  /// No description provided for @themealdbFooter.
  ///
  /// In en, this message translates to:
  /// **'Recipe data by TheMealDB · nutrition values are not supplied for every recipe.'**
  String get themealdbFooter;

  /// No description provided for @recipeCatalogError.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the recipe catalog. Check your internet connection.'**
  String get recipeCatalogError;

  /// No description provided for @recipeLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load these recipes. Try again.'**
  String get recipeLoadError;

  /// No description provided for @recipeCategoryError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this category. Try again.'**
  String get recipeCategoryError;

  /// No description provided for @recipeSearchError.
  ///
  /// In en, this message translates to:
  /// **'Online search is temporarily unavailable.'**
  String get recipeSearchError;

  /// No description provided for @recipeDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Recipe details are unavailable.'**
  String get recipeDetailsUnavailable;

  /// No description provided for @translatingRecipe.
  ///
  /// In en, this message translates to:
  /// **'Translating recipe…'**
  String get translatingRecipe;

  /// No description provided for @translationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Translation unavailable; showing the original.'**
  String get translationUnavailable;

  /// No description provided for @ingredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredients;

  /// No description provided for @cookingSteps.
  ///
  /// In en, this message translates to:
  /// **'Cooking steps'**
  String get cookingSteps;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @addIngredientsToBasket.
  ///
  /// In en, this message translates to:
  /// **'Add ingredients to basket'**
  String get addIngredientsToBasket;

  /// No description provided for @addIngredientsToGrocery.
  ///
  /// In en, this message translates to:
  /// **'Add ingredients to grocery list'**
  String get addIngredientsToGrocery;

  /// No description provided for @ingredientsAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Ingredients added to your grocery list.'**
  String get ingredientsAddedToast;

  /// No description provided for @recipeDetailsAction.
  ///
  /// In en, this message translates to:
  /// **'Recipe details'**
  String get recipeDetailsAction;

  /// No description provided for @addFavoriteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add favorite'**
  String get addFavoriteTooltip;

  /// No description provided for @removeFavoriteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove favorite'**
  String get removeFavoriteTooltip;

  /// No description provided for @themealdbDetailNote.
  ///
  /// In en, this message translates to:
  /// **'Recipe instructions provided by TheMealDB. Nutrition information may not be available.'**
  String get themealdbDetailNote;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @recipesFromIngredients.
  ///
  /// In en, this message translates to:
  /// **'Recipes from your ingredients'**
  String get recipesFromIngredients;

  /// No description provided for @iCanSee.
  ///
  /// In en, this message translates to:
  /// **'I can see'**
  String get iCanSee;

  /// No description provided for @aiRecipeDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Nutrition is an AI estimate. Double-check ingredients and cooking instructions before preparing.'**
  String get aiRecipeDisclaimer;

  /// No description provided for @filterGroupPrep.
  ///
  /// In en, this message translates to:
  /// **'Preparation Method'**
  String get filterGroupPrep;

  /// No description provided for @filterGroupDiets.
  ///
  /// In en, this message translates to:
  /// **'Diets'**
  String get filterGroupDiets;

  /// No description provided for @filterGroupOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get filterGroupOther;

  /// No description provided for @catChicken.
  ///
  /// In en, this message translates to:
  /// **'Chicken'**
  String get catChicken;

  /// No description provided for @catSeafood.
  ///
  /// In en, this message translates to:
  /// **'Seafood'**
  String get catSeafood;

  /// No description provided for @catSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get catSnack;

  /// No description provided for @catDessert.
  ///
  /// In en, this message translates to:
  /// **'Dessert'**
  String get catDessert;

  /// No description provided for @catSalad.
  ///
  /// In en, this message translates to:
  /// **'Salad'**
  String get catSalad;

  /// No description provided for @catShake.
  ///
  /// In en, this message translates to:
  /// **'Shake'**
  String get catShake;

  /// No description provided for @catSoup.
  ///
  /// In en, this message translates to:
  /// **'Soup'**
  String get catSoup;

  /// No description provided for @catSmoothie.
  ///
  /// In en, this message translates to:
  /// **'Smoothie'**
  String get catSmoothie;

  /// No description provided for @prepQuick.
  ///
  /// In en, this message translates to:
  /// **'Quickly Prepared'**
  String get prepQuick;

  /// No description provided for @prepOnTheGo.
  ///
  /// In en, this message translates to:
  /// **'On the Go'**
  String get prepOnTheGo;

  /// No description provided for @prepFewIngredients.
  ///
  /// In en, this message translates to:
  /// **'Few Ingredients'**
  String get prepFewIngredients;

  /// No description provided for @prepBaking.
  ///
  /// In en, this message translates to:
  /// **'Baking'**
  String get prepBaking;

  /// No description provided for @prepCasserole.
  ///
  /// In en, this message translates to:
  /// **'Casserole'**
  String get prepCasserole;

  /// No description provided for @prepEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get prepEasy;

  /// No description provided for @prepBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get prepBasic;

  /// No description provided for @dietLowCarb.
  ///
  /// In en, this message translates to:
  /// **'Low Carb'**
  String get dietLowCarb;

  /// No description provided for @dietLowFat.
  ///
  /// In en, this message translates to:
  /// **'Low Fat'**
  String get dietLowFat;

  /// No description provided for @dietHighProtein.
  ///
  /// In en, this message translates to:
  /// **'High Protein'**
  String get dietHighProtein;

  /// No description provided for @dietHighFiber.
  ///
  /// In en, this message translates to:
  /// **'High Fiber'**
  String get dietHighFiber;

  /// No description provided for @dietCleanEating.
  ///
  /// In en, this message translates to:
  /// **'Clean Eating'**
  String get dietCleanEating;

  /// No description provided for @dietKetogenic.
  ///
  /// In en, this message translates to:
  /// **'Ketogenic'**
  String get dietKetogenic;

  /// No description provided for @dietPescatarian.
  ///
  /// In en, this message translates to:
  /// **'Pescatarian'**
  String get dietPescatarian;

  /// No description provided for @dietSugarFree.
  ///
  /// In en, this message translates to:
  /// **'Sugar Free'**
  String get dietSugarFree;

  /// No description provided for @dietLactoseFree.
  ///
  /// In en, this message translates to:
  /// **'Lactose Free'**
  String get dietLactoseFree;

  /// No description provided for @dietGlutenFree.
  ///
  /// In en, this message translates to:
  /// **'Gluten Free'**
  String get dietGlutenFree;

  /// No description provided for @dietDetox.
  ///
  /// In en, this message translates to:
  /// **'Detox'**
  String get dietDetox;

  /// No description provided for @ingVegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get ingVegetables;

  /// No description provided for @ingFruits.
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get ingFruits;

  /// No description provided for @ingMeat.
  ///
  /// In en, this message translates to:
  /// **'Meat'**
  String get ingMeat;

  /// No description provided for @ingFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get ingFish;

  /// No description provided for @ingSweet.
  ///
  /// In en, this message translates to:
  /// **'Sweet'**
  String get ingSweet;

  /// No description provided for @otherChristmas.
  ///
  /// In en, this message translates to:
  /// **'Christmas'**
  String get otherChristmas;

  /// No description provided for @countryAmerican.
  ///
  /// In en, this message translates to:
  /// **'American'**
  String get countryAmerican;

  /// No description provided for @countryBritish.
  ///
  /// In en, this message translates to:
  /// **'British'**
  String get countryBritish;

  /// No description provided for @countryCanadian.
  ///
  /// In en, this message translates to:
  /// **'Canadian'**
  String get countryCanadian;

  /// No description provided for @countryChinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get countryChinese;

  /// No description provided for @countryCroatian.
  ///
  /// In en, this message translates to:
  /// **'Croatian'**
  String get countryCroatian;

  /// No description provided for @countryDutch.
  ///
  /// In en, this message translates to:
  /// **'Dutch'**
  String get countryDutch;

  /// No description provided for @countryEgyptian.
  ///
  /// In en, this message translates to:
  /// **'Egyptian'**
  String get countryEgyptian;

  /// No description provided for @countryFilipino.
  ///
  /// In en, this message translates to:
  /// **'Filipino'**
  String get countryFilipino;

  /// No description provided for @countryFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get countryFrench;

  /// No description provided for @countryGreek.
  ///
  /// In en, this message translates to:
  /// **'Greek'**
  String get countryGreek;

  /// No description provided for @countryIndian.
  ///
  /// In en, this message translates to:
  /// **'Indian'**
  String get countryIndian;

  /// No description provided for @countryIrish.
  ///
  /// In en, this message translates to:
  /// **'Irish'**
  String get countryIrish;

  /// No description provided for @countryItalian.
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get countryItalian;

  /// No description provided for @countryJamaican.
  ///
  /// In en, this message translates to:
  /// **'Jamaican'**
  String get countryJamaican;

  /// No description provided for @countryJapanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get countryJapanese;

  /// No description provided for @countryKenyan.
  ///
  /// In en, this message translates to:
  /// **'Kenyan'**
  String get countryKenyan;

  /// No description provided for @countryMalaysian.
  ///
  /// In en, this message translates to:
  /// **'Malaysian'**
  String get countryMalaysian;

  /// No description provided for @countryMexican.
  ///
  /// In en, this message translates to:
  /// **'Mexican'**
  String get countryMexican;

  /// No description provided for @countryMoroccan.
  ///
  /// In en, this message translates to:
  /// **'Moroccan'**
  String get countryMoroccan;

  /// No description provided for @countryPolish.
  ///
  /// In en, this message translates to:
  /// **'Polish'**
  String get countryPolish;

  /// No description provided for @countryPortuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get countryPortuguese;

  /// No description provided for @countryRussian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get countryRussian;

  /// No description provided for @countrySpanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get countrySpanish;

  /// No description provided for @countryThai.
  ///
  /// In en, this message translates to:
  /// **'Thai'**
  String get countryThai;

  /// No description provided for @countryTunisian.
  ///
  /// In en, this message translates to:
  /// **'Tunisian'**
  String get countryTunisian;

  /// No description provided for @countryTurkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get countryTurkish;

  /// No description provided for @countryUkrainian.
  ///
  /// In en, this message translates to:
  /// **'Ukrainian'**
  String get countryUkrainian;

  /// No description provided for @countryVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Vietnamese'**
  String get countryVietnamese;

  /// No description provided for @yakurtLifePro.
  ///
  /// In en, this message translates to:
  /// **'YakurtLife Pro'**
  String get yakurtLifePro;

  /// No description provided for @proHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'A little more support for your goals'**
  String get proHeroTitle;

  /// No description provided for @proHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simple nutrition tracking, with more room to grow.'**
  String get proHeroSubtitle;

  /// No description provided for @monthlyPlan.
  ///
  /// In en, this message translates to:
  /// **'Monthly plan'**
  String get monthlyPlan;

  /// No description provided for @cancelAnytime.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime'**
  String get cancelAnytime;

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get perMonth;

  /// No description provided for @targetPriceNote.
  ///
  /// In en, this message translates to:
  /// **'Target price. Google Play will show your local price when billing is set up.'**
  String get targetPriceNote;

  /// No description provided for @proFeatureScansTitle.
  ///
  /// In en, this message translates to:
  /// **'30 AI food scans each day'**
  String get proFeatureScansTitle;

  /// No description provided for @proFeatureScansSub.
  ///
  /// In en, this message translates to:
  /// **'Free includes {count} scans per day.'**
  String proFeatureScansSub(int count);

  /// No description provided for @proFeatureRecipesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recipes in your language'**
  String get proFeatureRecipesTitle;

  /// No description provided for @proFeatureRecipesSub.
  ///
  /// In en, this message translates to:
  /// **'Keep translations and nutrition guidance together.'**
  String get proFeatureRecipesSub;

  /// No description provided for @proFeatureRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore across devices'**
  String get proFeatureRestoreTitle;

  /// No description provided for @proFeatureRestoreSub.
  ///
  /// In en, this message translates to:
  /// **'Pro follows your YakurtLife account.'**
  String get proFeatureRestoreSub;

  /// No description provided for @proIsActive.
  ///
  /// In en, this message translates to:
  /// **'Pro is active'**
  String get proIsActive;

  /// No description provided for @subscriptionVerified.
  ///
  /// In en, this message translates to:
  /// **'Subscription verified'**
  String get subscriptionVerified;

  /// No description provided for @proAccessThrough.
  ///
  /// In en, this message translates to:
  /// **'Access through {date}'**
  String proAccessThrough(String date);

  /// No description provided for @playBillingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Play billing is unavailable on this device.'**
  String get playBillingUnavailable;

  /// No description provided for @playSubUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The subscription is not available yet. It must be created in Play Console and installed from a Play testing track.'**
  String get playSubUnavailable;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// No description provided for @playBillingFooter.
  ///
  /// In en, this message translates to:
  /// **'Subscription billed monthly by Google Play. The price shown by Google Play at checkout applies. Manage or cancel it from your Google Play subscriptions.'**
  String get playBillingFooter;

  /// No description provided for @playCouldNotStart.
  ///
  /// In en, this message translates to:
  /// **'Google Play could not start the purchase.'**
  String get playCouldNotStart;

  /// No description provided for @playPending.
  ///
  /// In en, this message translates to:
  /// **'Purchase pending in Google Play.'**
  String get playPending;

  /// No description provided for @proActivated.
  ///
  /// In en, this message translates to:
  /// **'YakurtLife Pro is active.'**
  String get proActivated;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed.'**
  String get purchaseFailed;

  /// No description provided for @adminUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Admin access is unavailable for this account.'**
  String get adminUnavailable;

  /// No description provided for @adminNoPermissions.
  ///
  /// In en, this message translates to:
  /// **'No admin permissions are assigned.'**
  String get adminNoPermissions;

  /// No description provided for @adminAiFeedback.
  ///
  /// In en, this message translates to:
  /// **'AI feedback'**
  String get adminAiFeedback;

  /// No description provided for @adminUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminUsers;

  /// No description provided for @adminAudit.
  ///
  /// In en, this message translates to:
  /// **'Audit'**
  String get adminAudit;

  /// No description provided for @adminLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get adminLast30Days;

  /// No description provided for @adminTotalUsers.
  ///
  /// In en, this message translates to:
  /// **'Total users'**
  String get adminTotalUsers;

  /// No description provided for @adminNewUsers.
  ///
  /// In en, this message translates to:
  /// **'New users'**
  String get adminNewUsers;

  /// No description provided for @adminAiScans.
  ///
  /// In en, this message translates to:
  /// **'AI scans'**
  String get adminAiScans;

  /// No description provided for @adminScansToday.
  ///
  /// In en, this message translates to:
  /// **'Scans today'**
  String get adminScansToday;

  /// No description provided for @adminFeedbackResponses.
  ///
  /// In en, this message translates to:
  /// **'Feedback responses'**
  String get adminFeedbackResponses;

  /// No description provided for @adminAccuracyFeedback.
  ///
  /// In en, this message translates to:
  /// **'Accuracy feedback'**
  String get adminAccuracyFeedback;

  /// No description provided for @adminProSubscribers.
  ///
  /// In en, this message translates to:
  /// **'Pro subscribers'**
  String get adminProSubscribers;

  /// No description provided for @adminProConversion.
  ///
  /// In en, this message translates to:
  /// **'Pro conversion'**
  String get adminProConversion;

  /// No description provided for @adminAggregatedNote.
  ///
  /// In en, this message translates to:
  /// **'Metrics are aggregated. Personal meal and weight records are not shown here.'**
  String get adminAggregatedNote;

  /// No description provided for @adminResponses.
  ///
  /// In en, this message translates to:
  /// **'Responses'**
  String get adminResponses;

  /// No description provided for @adminMarkedAccurate.
  ///
  /// In en, this message translates to:
  /// **'Marked accurate'**
  String get adminMarkedAccurate;

  /// No description provided for @adminReportedIssue.
  ///
  /// In en, this message translates to:
  /// **'Reported issue'**
  String get adminReportedIssue;

  /// No description provided for @adminNoIssues.
  ///
  /// In en, this message translates to:
  /// **'No issue reports in this period.'**
  String get adminNoIssues;

  /// No description provided for @adminAggregateFeedbackNote.
  ///
  /// In en, this message translates to:
  /// **'Only aggregate feedback is shown; individual users and meals are not exposed.'**
  String get adminAggregateFeedbackNote;

  /// No description provided for @adminDisableAccount.
  ///
  /// In en, this message translates to:
  /// **'Disable account'**
  String get adminDisableAccount;

  /// No description provided for @adminEnableAccount.
  ///
  /// In en, this message translates to:
  /// **'Enable account'**
  String get adminEnableAccount;

  /// No description provided for @adminSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search name or email'**
  String get adminSearchHint;

  /// No description provided for @adminLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this admin view.'**
  String get adminLoadError;

  /// No description provided for @shareFreshStart.
  ///
  /// In en, this message translates to:
  /// **'A fresh start, one meal at a time.'**
  String get shareFreshStart;

  /// No description provided for @shareTrackedWith.
  ///
  /// In en, this message translates to:
  /// **'Tracked with YakurtLife'**
  String get shareTrackedWith;

  /// No description provided for @shareCelebrateHeading.
  ///
  /// In en, this message translates to:
  /// **'A day worth celebrating'**
  String get shareCelebrateHeading;

  /// No description provided for @shareSuccessSub.
  ///
  /// In en, this message translates to:
  /// **'{date} · {activeDays} active days'**
  String shareSuccessSub(String date, int activeDays);

  /// No description provided for @shareSuccessFooter.
  ///
  /// In en, this message translates to:
  /// **'{meals} meals · {greenDays} green days · {weightChange} kg · YakurtLife'**
  String shareSuccessFooter(int meals, int greenDays, String weightChange);

  /// No description provided for @shareMyProgress.
  ///
  /// In en, this message translates to:
  /// **'My YakurtLife progress'**
  String get shareMyProgress;

  /// No description provided for @shareDefaultQuote.
  ///
  /// In en, this message translates to:
  /// **'A delicious day begins with small choices'**
  String get shareDefaultQuote;

  /// No description provided for @shareKcalGoal.
  ///
  /// In en, this message translates to:
  /// **'kcal / {goal} kcal goal'**
  String shareKcalGoal(int goal);

  /// No description provided for @shareAboveGoal.
  ///
  /// In en, this message translates to:
  /// **'{diff} kcal above'**
  String shareAboveGoal(int diff);

  /// No description provided for @shareToGoal.
  ///
  /// In en, this message translates to:
  /// **'{diff} kcal to goal'**
  String shareToGoal(int diff);

  /// No description provided for @shareTodaysPlate.
  ///
  /// In en, this message translates to:
  /// **'TODAY’S PLATE'**
  String get shareTodaysPlate;

  /// No description provided for @syncPendingBadge.
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get syncPendingBadge;

  /// No description provided for @syncFailedBadge.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncFailedBadge;

  /// No description provided for @syncBannerPending.
  ///
  /// In en, this message translates to:
  /// **'{count} changes pending sync'**
  String syncBannerPending(int count);

  /// No description provided for @syncBannerSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing changes...'**
  String get syncBannerSyncing;

  /// No description provided for @syncBannerFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} items failed to sync'**
  String syncBannerFailed(int count);

  /// No description provided for @syncBannerPausedAuth.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to resume syncing'**
  String get syncBannerPausedAuth;

  /// No description provided for @syncNowAction.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNowAction;

  /// No description provided for @syncReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get syncReviewAction;

  /// No description provided for @syncFailedSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Items that failed to sync'**
  String get syncFailedSheetTitle;

  /// No description provided for @syncDiscardAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get syncDiscardAction;

  /// No description provided for @syncFailedItemHint.
  ///
  /// In en, this message translates to:
  /// **'The server rejected this item. You can retry or discard it.'**
  String get syncFailedItemHint;

  /// No description provided for @barcodeScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode'**
  String get barcodeScannerTitle;

  /// No description provided for @barcodeScannerHint.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at a food barcode'**
  String get barcodeScannerHint;

  /// No description provided for @barcodeEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter code manually'**
  String get barcodeEnterManually;

  /// No description provided for @barcodeToggleFlash.
  ///
  /// In en, this message translates to:
  /// **'Toggle flash'**
  String get barcodeToggleFlash;

  /// No description provided for @barcodeCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is required to scan barcodes. You can still enter the code manually.'**
  String get barcodeCameraDenied;

  /// No description provided for @barcodeCameraPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission was permanently denied. Open Settings to enable it, or enter the barcode manually.'**
  String get barcodeCameraPermanentlyDenied;

  /// No description provided for @openSettingsAction.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettingsAction;

  /// No description provided for @barcodeMissingNutrition.
  ///
  /// In en, this message translates to:
  /// **'This product was found, but its nutrition data is incomplete on OpenFoodFacts. You can enter the values manually.'**
  String get barcodeMissingNutrition;

  /// No description provided for @barcodeNotFoundManualHint.
  ///
  /// In en, this message translates to:
  /// **'No product matched code {code}. You can enter this food manually.'**
  String barcodeNotFoundManualHint(String code);

  /// No description provided for @enterFoodManually.
  ///
  /// In en, this message translates to:
  /// **'Enter food manually'**
  String get enterFoodManually;

  /// No description provided for @manualFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Add food manually'**
  String get manualFoodTitle;

  /// No description provided for @nutritionPerServing.
  ///
  /// In en, this message translates to:
  /// **'Per serving ({serving})'**
  String nutritionPerServing(String serving);

  /// No description provided for @nutritionUnitPer100g.
  ///
  /// In en, this message translates to:
  /// **'Per 100 g'**
  String get nutritionUnitPer100g;

  /// No description provided for @nutritionUnitPerServing.
  ///
  /// In en, this message translates to:
  /// **'Per serving'**
  String get nutritionUnitPerServing;

  /// No description provided for @servingsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Number of servings'**
  String get servingsCountLabel;

  /// No description provided for @nutritionMissingValue.
  ///
  /// In en, this message translates to:
  /// **'Not listed'**
  String get nutritionMissingValue;

  /// No description provided for @reminderPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission is off. Allow notifications to receive daily meal reminders.'**
  String get reminderPermissionDenied;

  /// No description provided for @reminderPermissionPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission is blocked in system settings. Open Settings to allow reminders.'**
  String get reminderPermissionPermanentlyDenied;

  /// No description provided for @reminderActiveSummary.
  ///
  /// In en, this message translates to:
  /// **'Daily meal reminders are scheduled (approximate delivery time).'**
  String get reminderActiveSummary;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Meal reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders to log your meals in YakurtLife'**
  String get reminderChannelDesc;

  /// No description provided for @reminderBreakfastTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for breakfast'**
  String get reminderBreakfastTitle;

  /// No description provided for @reminderBreakfastBody.
  ///
  /// In en, this message translates to:
  /// **'Log your breakfast in YakurtLife to keep your nutrition on track.'**
  String get reminderBreakfastBody;

  /// No description provided for @reminderLunchTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for lunch'**
  String get reminderLunchTitle;

  /// No description provided for @reminderLunchBody.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget to log your lunch in YakurtLife.'**
  String get reminderLunchBody;

  /// No description provided for @reminderDinnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for dinner'**
  String get reminderDinnerTitle;

  /// No description provided for @reminderDinnerBody.
  ///
  /// In en, this message translates to:
  /// **'Log your dinner in YakurtLife to finish today\'s diary.'**
  String get reminderDinnerBody;

  /// No description provided for @reminderTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily at {time}'**
  String reminderTimeLabel(String time);

  /// No description provided for @voiceListening.
  ///
  /// In en, this message translates to:
  /// **'Listening… speak a food name'**
  String get voiceListening;

  /// No description provided for @voiceStopAction.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get voiceStopAction;

  /// No description provided for @voiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice search is not available for this language on your device.'**
  String get voiceUnavailable;

  /// No description provided for @voiceMicDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required for voice search.'**
  String get voiceMicDenied;

  /// No description provided for @voiceMicPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission was permanently denied. Open Settings to enable voice search.'**
  String get voiceMicPermanentlyDenied;

  /// No description provided for @voiceTimeout.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t catch anything. Try speaking closer to the microphone.'**
  String get voiceTimeout;

  /// No description provided for @voiceError.
  ///
  /// In en, this message translates to:
  /// **'Voice search stopped unexpectedly. Please try again.'**
  String get voiceError;

  /// No description provided for @chartsProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress charts'**
  String get chartsProgressTitle;

  /// No description provided for @chartRange7Days.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get chartRange7Days;

  /// No description provided for @chartRange30Days.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get chartRange30Days;

  /// No description provided for @chartWeightTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight trend'**
  String get chartWeightTrendTitle;

  /// No description provided for @chartWeightEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Not enough dated weight entries'**
  String get chartWeightEmptyTitle;

  /// No description provided for @chartWeightEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Log at least 2 weigh-ins with dates to view your trend. Legacy entries without dates are excluded.'**
  String get chartWeightEmptyBody;

  /// No description provided for @chartWeightSemantics.
  ///
  /// In en, this message translates to:
  /// **'Weight trend chart with {count} dated entries, latest {latest} kg.'**
  String chartWeightSemantics(int count, String latest);

  /// No description provided for @chartCaloriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Calories & macros'**
  String get chartCaloriesTitle;

  /// No description provided for @chartGoalLineLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal: {kcal} kcal'**
  String chartGoalLineLabel(String kcal);

  /// No description provided for @chartCaloriesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No nutrition data in this period'**
  String get chartCaloriesEmptyTitle;

  /// No description provided for @chartCaloriesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Log meals to see your daily calories and macro breakdown here.'**
  String get chartCaloriesEmptyBody;

  /// No description provided for @chartCaloriesSemantics.
  ///
  /// In en, this message translates to:
  /// **'Calorie chart for the last {days} days. Average {avg} kcal per logged day versus your {goal} kcal goal.'**
  String chartCaloriesSemantics(int days, String avg, String goal);

  /// No description provided for @chartMacrosBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Average macros (logged days)'**
  String get chartMacrosBreakdown;

  /// No description provided for @chartTargetWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Target: {weight} kg'**
  String chartTargetWeightLabel(String weight);

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingSexAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sex & age'**
  String get onboardingSexAgeTitle;

  /// No description provided for @onboardingSexAgeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used only to calculate a safe daily calorie target.'**
  String get onboardingSexAgeSubtitle;

  /// No description provided for @onboardingHeightWeightTitle.
  ///
  /// In en, this message translates to:
  /// **'Height & current weight'**
  String get onboardingHeightWeightTitle;

  /// No description provided for @onboardingHeightWeightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used to estimate daily energy needs. Editable anytime in Settings.'**
  String get onboardingHeightWeightSubtitle;

  /// No description provided for @onboardingPaceSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly pace'**
  String get onboardingPaceSectionTitle;

  /// No description provided for @onboardingNameSkipHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — you can skip or change this anytime in Settings.'**
  String get onboardingNameSkipHint;

  /// No description provided for @tryWithoutSignIn.
  ///
  /// In en, this message translates to:
  /// **'Try without signing in'**
  String get tryWithoutSignIn;

  /// No description provided for @guestModeBadge.
  ///
  /// In en, this message translates to:
  /// **'Guest mode'**
  String get guestModeBadge;

  /// No description provided for @guestDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guestDefaultName;

  /// No description provided for @guestLocalOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Stored on this device only'**
  String get guestLocalOnlyTitle;

  /// No description provided for @guestLocalOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'Your Guest data is saved only on this device and will be lost if you uninstall the app. Sign in with Google anytime to back it up.'**
  String get guestLocalOnlyNotice;

  /// No description provided for @guestBannerCompact.
  ///
  /// In en, this message translates to:
  /// **'Guest mode · Saved on this device only'**
  String get guestBannerCompact;

  /// No description provided for @guestSignInToBackup.
  ///
  /// In en, this message translates to:
  /// **'Sign in to back up'**
  String get guestSignInToBackup;

  /// No description provided for @guestSignInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get guestSignInAction;

  /// No description provided for @guestFeatureRequiresAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to use {feature}'**
  String guestFeatureRequiresAccountTitle(String feature);

  /// No description provided for @guestFeatureRequiresAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This feature requires a YakurtLife account. Sign in with Google to unlock it and back up your local diary.'**
  String get guestFeatureRequiresAccountBody;

  /// No description provided for @guestFeatureAiScan.
  ///
  /// In en, this message translates to:
  /// **'AI photo scan'**
  String get guestFeatureAiScan;

  /// No description provided for @guestFeatureRewards.
  ///
  /// In en, this message translates to:
  /// **'Streaks & Rewards'**
  String get guestFeatureRewards;

  /// No description provided for @guestFeaturePro.
  ///
  /// In en, this message translates to:
  /// **'YakurtLife Pro'**
  String get guestFeaturePro;

  /// No description provided for @guestFeatureRecipePhoto.
  ///
  /// In en, this message translates to:
  /// **'AI recipes from photo'**
  String get guestFeatureRecipePhoto;

  /// No description provided for @guestMergedServerProfileKept.
  ///
  /// In en, this message translates to:
  /// **'Signed in! Your existing account profile was kept instead of the Guest profile. You can update it in Settings.'**
  String get guestMergedServerProfileKept;

  /// No description provided for @guestMergedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Signed in! Your Guest data has been moved to your account and queued to sync.'**
  String get guestMergedSuccess;

  /// No description provided for @guestMergeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not link your Guest data right now. Your local Guest data is still safe on this device.'**
  String get guestMergeFailed;

  /// No description provided for @guestOpenProfileSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get guestOpenProfileSettings;

  /// No description provided for @guestClearDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear Guest data'**
  String get guestClearDataTitle;

  /// No description provided for @guestClearDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove all local Guest diary data on this device'**
  String get guestClearDataSubtitle;

  /// No description provided for @guestClearDataMessage.
  ///
  /// In en, this message translates to:
  /// **'All meals, weights, water, and activities saved in Guest mode on this device will be permanently removed.'**
  String get guestClearDataMessage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'en',
        'es',
        'fr',
        'hi',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
