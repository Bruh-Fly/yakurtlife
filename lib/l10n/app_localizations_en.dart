// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'YakurtLife';

  @override
  String get navDiary => 'Diary';

  @override
  String get navRecipes => 'Recipes';

  @override
  String get navProfile => 'Profile';

  @override
  String get navPro => 'Pro';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get summary => 'Summary';

  @override
  String get details => 'Details';

  @override
  String get eaten => 'Eaten';

  @override
  String get remaining => 'Remaining';

  @override
  String get burned => 'Burned';

  @override
  String get nutrition => 'Nutrition';

  @override
  String get more => 'More';

  @override
  String get breakfast => 'Breakfast';

  @override
  String get lunch => 'Lunch';

  @override
  String get dinner => 'Dinner';

  @override
  String get snacks => 'Snacks';

  @override
  String get calories => 'Calories';

  @override
  String get protein => 'Protein';

  @override
  String get carbs => 'Carbs';

  @override
  String get carbohydrates => 'Carbohydrates';

  @override
  String get fat => 'Fat';

  @override
  String get totalFat => 'Total fat';

  @override
  String get kcal => 'kcal';

  @override
  String get kcalPerDay => 'kcal / day';

  @override
  String get goal => 'Goal';

  @override
  String get meals => 'Meals';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get confirm => 'Confirm';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get add => 'Add';

  @override
  String get apply => 'Apply';

  @override
  String get done => 'Done';

  @override
  String doneCount(int count) {
    return 'Done · $count added';
  }

  @override
  String get back => 'Back';

  @override
  String get continueBtn => 'Continue';

  @override
  String get getStarted => 'Get Started';

  @override
  String get reset => 'Reset';

  @override
  String get update => 'Update';

  @override
  String get search => 'Search';

  @override
  String get camera => 'Camera';

  @override
  String get barcode => 'Barcode';

  @override
  String get voiceText => 'Voice/Text';

  @override
  String get share => 'Share';

  @override
  String get preparingShare => 'Preparing share…';

  @override
  String get errorTitle => 'Error';

  @override
  String get loadingEllipsis => 'Loading…';

  @override
  String get notSignedIn => 'Not signed in';

  @override
  String get yes => 'Yes';

  @override
  String get other => 'Other';

  @override
  String get stepsUnit => 'steps';

  @override
  String get daysUnit => 'days';

  @override
  String get minUnit => 'min';

  @override
  String get cupsUnit => 'cups';

  @override
  String get activeStatus => 'Active';

  @override
  String get disabledStatus => 'Disabled';

  @override
  String get errorDefault =>
      'Something went wrong while connecting. Please try again.';

  @override
  String get errorTimeout =>
      'The server is taking too long to respond. Please try again shortly.';

  @override
  String get errorNetwork =>
      'Unable to reach the server. Check your internet connection and try again.';

  @override
  String get errorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get errorRateLimited =>
      'You have used today’s food analysis allowance. New scans are available at midnight.';

  @override
  String get errorImageTooLarge => 'Image must be smaller than 150 KB.';

  @override
  String get errorProfileUnavailable => 'Profile is not available.';

  @override
  String get signInFailed => 'Sign in failed. Please try again.';

  @override
  String get noSavedProfileFound =>
      'No saved profile was found for this account. Check your Google account or internet connection and try again.';

  @override
  String get welcomeHeadline => 'Balanced eating,\naligned with your goal.';

  @override
  String get welcomeSubtitle => 'Log meals and track nutrition every day.';

  @override
  String get welcomeBenefitPhoto => 'Analyze meals from photos';

  @override
  String get welcomeBenefitMacros => 'Track calories and macros';

  @override
  String get welcomeBenefitGoals => 'Goals tailored to you';

  @override
  String get welcomeHaveAccount => 'I already have an account';

  @override
  String onboardingStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onboardingPrivacyHint =>
      'This information is only used to personalize your goals.';

  @override
  String get onboardingEyebrowGoal => 'GOAL';

  @override
  String get onboardingEyebrowRate => 'PACE';

  @override
  String get onboardingEyebrowBody => 'BODY INFO';

  @override
  String get onboardingEyebrowTarget => 'YOUR GOAL';

  @override
  String get onboardingEyebrowActivity => 'ACTIVITY';

  @override
  String get onboardingEyebrowDiet => 'EATING HABITS';

  @override
  String get onboardingEyebrowMeals => 'MEAL SCHEDULE';

  @override
  String get onboardingEyebrowRecovery => 'RECOVERY';

  @override
  String get onboardingEyebrowPersonal => 'PERSONALIZE';

  @override
  String get onboardingGoalTitle => 'What would you like to achieve?';

  @override
  String get onboardingGoalSubtitle =>
      'We’ll personalize your plan based on your goal.';

  @override
  String get onboardingRateTitle => 'How fast would you like to progress?';

  @override
  String get onboardingRateSubtitle =>
      'This estimate is just a starting point—you can adjust it anytime.';

  @override
  String get onboardingSexTitle => 'What is your biological sex?';

  @override
  String get onboardingSexSubtitle =>
      'This helps estimate your daily energy needs more accurately.';

  @override
  String get onboardingNameTitle => 'What should we call you?';

  @override
  String get onboardingNameSubtitle =>
      'Your name will appear in greetings and your plan.';

  @override
  String get onboardingNameLabel => 'Your name';

  @override
  String get onboardingNameHint => 'Enter your name';

  @override
  String get onboardingWelcomeGreeting => 'Welcome,';

  @override
  String get onboardingWelcomePlain => 'Welcome';

  @override
  String get onboardingWelcomeMessage =>
      'Let’s finish a few quick details to create your personalized plan.';

  @override
  String get onboardingAgeTitle => 'How old are you?';

  @override
  String get onboardingAgeSubtitle =>
      'Age affects how much energy your body uses.';

  @override
  String get onboardingAgeUnit => 'years';

  @override
  String get onboardingHeightTitle => 'What is your height?';

  @override
  String get onboardingHeightSubtitle =>
      'Adjust the slider to the closest measurement.';

  @override
  String get onboardingWeightTitle => 'What is your current weight?';

  @override
  String get onboardingWeightSubtitle =>
      'Used as a starting point to track your progress.';

  @override
  String get onboardingTargetWeightTitle => 'What is your target weight?';

  @override
  String get onboardingTargetWeightSubtitle =>
      'You can update your goal anytime.';

  @override
  String get onboardingActivityTitle => 'What is your daily activity level?';

  @override
  String get onboardingActivitySubtitle =>
      'Choose the option closest to your typical week.';

  @override
  String get onboardingDietTitle => 'Do you follow a specific diet?';

  @override
  String get onboardingDietSubtitle => 'Choose what fits you best.';

  @override
  String get onboardingMealsTitle =>
      'How many meals do you usually eat per day?';

  @override
  String get onboardingMealsSubtitle =>
      'Your plan will split daily calories across these meals.';

  @override
  String get onboardingExerciseTitle => 'How often do you exercise?';

  @override
  String get onboardingExerciseSubtitle => 'Average sessions per week.';

  @override
  String get onboardingSleepTitle => 'How long do you usually sleep?';

  @override
  String get onboardingSleepSubtitle => 'Sleep supports energy and recovery.';

  @override
  String get optGoalLoseDetail => 'Reduce body fat at a sustainable pace';

  @override
  String get optGoalMaintain => 'Maintain weight';

  @override
  String get optGoalMaintainDetail => 'Eat balanced meals every day';

  @override
  String get optGoalGainDetail => 'Gain weight and healthy mass';

  @override
  String get optRateSlow => 'Slow';

  @override
  String get optRateSlowDetail => 'Small adjustments, easy to maintain';

  @override
  String get optRateModerate => 'Steady';

  @override
  String get optRateModerateDetail => 'Balanced progress and habits';

  @override
  String get optRateFast => 'Faster';

  @override
  String get optRateFastDetail => 'Larger daily adjustment';

  @override
  String get optSexFemaleDetail => 'Uses female physiological formula';

  @override
  String get optSexMaleDetail => 'Uses male physiological formula';

  @override
  String get optActSedentaryDetail => 'Mostly sitting, little exercise';

  @override
  String get optActLightDetail => 'Exercise 1–3 days per week';

  @override
  String get optActModerateDetail => 'Exercise 3–5 days per week';

  @override
  String get optActActiveDetail => 'Hard exercise 6–7 days per week';

  @override
  String get optActVeryActiveDetail => 'Physical job and frequent training';

  @override
  String get optDietNoneDetail => 'I eat a variety of foods';

  @override
  String get optDietVegetarianDetail => 'No meat';

  @override
  String get optDietVeganDetail => 'No animal products';

  @override
  String get optDietGlutenFreeDetail => 'Limit wheat and gluten';

  @override
  String get optDietDairyFreeDetail => 'Avoid milk and dairy products';

  @override
  String get optMeals2 => '2 meals';

  @override
  String get optMeals2Detail => 'Larger meals';

  @override
  String get optMeals3 => '3 meals';

  @override
  String get optMeals3Detail => 'Breakfast, lunch and dinner';

  @override
  String get optMeals4 => '4 meals';

  @override
  String get optMeals4Detail => 'Spread evenly across the day';

  @override
  String get optMeals5 => '5+ meals';

  @override
  String get optMeals5Detail => 'Smaller frequent meals';

  @override
  String get optExNever => 'Rarely';

  @override
  String get optExNeverDetail => 'No fixed routine yet';

  @override
  String get optEx12 => '1–2 sessions';

  @override
  String get optEx12Detail => 'Occasional workouts';

  @override
  String get optEx34 => '3–4 sessions';

  @override
  String get optEx34Detail => 'Consistent workout routine';

  @override
  String get optEx5Plus => '5+ sessions';

  @override
  String get optEx5PlusDetail => 'Frequent training';

  @override
  String get optSleepLess6 => 'Under 6 hours';

  @override
  String get optSleepLess6Detail => 'Often up late or short sleep';

  @override
  String get optSleep67 => '6–7 hours';

  @override
  String get optSleep67Detail => 'Moderate sleep duration';

  @override
  String get optSleep78 => '7–8 hours';

  @override
  String get optSleep78Detail => 'Most common range';

  @override
  String get optSleep8Plus => 'Over 8 hours';

  @override
  String get optSleep8PlusDetail => 'Longer rest duration';

  @override
  String get planEyebrow => 'YOUR PLAN';

  @override
  String planReadyTitle(String name) {
    return '$name, your plan is ready';
  }

  @override
  String planGoalPaceSubtitle(String goal, String rate) {
    return '$goal · $rate pace';
  }

  @override
  String get planEnergyTarget => 'ENERGY TARGET';

  @override
  String get planNutritionTarget => 'NUTRITION TARGET';

  @override
  String get planMealSplitTitle => 'Suggested meal split';

  @override
  String get morningSnack => 'Morning snack';

  @override
  String get afternoonSnack => 'Afternoon snack';

  @override
  String get planSafetyMaintenance =>
      'Your daily target was kept at maintenance calories to protect your health.';

  @override
  String planSafetyFloor(int calories) {
    return 'Your target was kept at the safe minimum ($calories kcal/day) to avoid excessive deficit.';
  }

  @override
  String get planDisclaimer =>
      'This is an initial estimate. Adjust based on how you feel and professional advice when needed.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get signInSaveHint =>
      'Sign in to save your profile and sync your diary.';

  @override
  String get history => 'History';

  @override
  String get foodDiary => 'Food diary';

  @override
  String foodsCount(int count) {
    return '$count foods';
  }

  @override
  String get noFoodToday => 'No food logged today yet';

  @override
  String get noFoodThisDay => 'No food logged on this day';

  @override
  String get tapPlusFirstMeal => 'Tap + in Nutrition to log your first meal.';

  @override
  String get couldNotDeleteMeal =>
      'Could not delete meal. Check your connection and try again.';

  @override
  String get chooseDiaryDate => 'Choose diary date';

  @override
  String openMealTooltip(String meal) {
    return 'Open $meal';
  }

  @override
  String addMealTooltip(String meal) {
    return 'Add food to $meal';
  }

  @override
  String get measurements => 'Measurements';

  @override
  String get weight => 'Weight';

  @override
  String get weightGoal => 'Weight goal';

  @override
  String get dailyTargetAdjustsWeight => 'Daily target adjusts with weight';

  @override
  String get decreaseWeightTooltip => 'Decrease weight by 0.1 kg';

  @override
  String get increaseWeightTooltip => 'Increase weight by 0.1 kg';

  @override
  String get fasting => 'Fasting';

  @override
  String get fastingPromoDesc =>
      'Manage your fasting routine · plan and track your fasts.';

  @override
  String get goToFasting => 'Go to Fasting';

  @override
  String get water => 'Water';

  @override
  String waterCupSemantic(int index, int total) {
    return 'Water cup $index of $total';
  }

  @override
  String get activities => 'Activities';

  @override
  String get kcalBurned => 'kcal burned';

  @override
  String get connect => 'Connect';

  @override
  String get trackStepsManually => 'Track steps manually';

  @override
  String get healthConnectDenied =>
      'Health Connect permission was not granted.';

  @override
  String healthConnectSynced(int steps) {
    return 'Synced $steps steps from Health Connect.';
  }

  @override
  String get healthConnectSetupHint =>
      'Install and set up Health Connect, then connect apps such as Samsung Health inside it.';

  @override
  String get addActivity => 'Add activity';

  @override
  String get custom => 'Custom';

  @override
  String get searchActivities => 'Search activities';

  @override
  String get addPersonalActivity => 'Add personal activity';

  @override
  String get activityName => 'Activity name';

  @override
  String get duration => 'Duration';

  @override
  String get distance => 'Distance';

  @override
  String get note => 'Note';

  @override
  String get howWasYourDay => 'How was your day?';

  @override
  String get addNote => 'Add Note';

  @override
  String get addANote => 'Add a note';

  @override
  String get saveNote => 'Save note';

  @override
  String get trackFeelings => 'Track your health & feelings';

  @override
  String get mood1 => 'Not great';

  @override
  String get mood2 => 'Okay';

  @override
  String get mood3 => 'Good';

  @override
  String get mood4 => 'Very good';

  @override
  String get mood5 => 'Excellent';

  @override
  String get deleteMealTitle => 'Delete food?';

  @override
  String deleteMealConfirm(String name) {
    return 'Remove “$name” from your diary?';
  }

  @override
  String get cameraTitle => 'Food Scanner';

  @override
  String get cameraNoDevice => 'No camera found on this device.';

  @override
  String get cameraPermissionDenied =>
      'YakurtLife needs Camera permission. Please enable it in your device Settings.';

  @override
  String get cameraOpenFailed => 'Could not open the camera on this device.';

  @override
  String get cameraOpening => 'Opening camera…';

  @override
  String get cameraNotReady =>
      'Camera is not ready yet. Please try again in a moment.';

  @override
  String get cameraCaptureFailed =>
      'Could not take the photo. Please try again.';

  @override
  String get cameraGalleryFailed =>
      'Could not open photo library. Check permissions in Settings.';

  @override
  String get cameraEmptyConverted =>
      'The processed image is empty. Please capture or choose another photo.';

  @override
  String get cameraUnsupportedImage =>
      'Could not process this image. Choose JPEG, PNG, or WebP, or capture directly in YakurtLife.';

  @override
  String get cameraFrameHint =>
      'Place your meal inside the frame and tap capture';

  @override
  String get cameraAiNote => 'Photos are sent to AI to estimate nutrition';

  @override
  String get cameraGallery => 'Gallery';

  @override
  String get cameraTips => 'Tips';

  @override
  String get cameraAnalyzing => 'Analyzing…';

  @override
  String get cameraPreparingImage => 'Preparing image…';

  @override
  String get cameraCalculating => 'Estimating calories and nutrition…';

  @override
  String get upgradePro => 'Get Pro';

  @override
  String get cameraTipsTitle => 'Tips for best results';

  @override
  String get cameraTip1 => 'Shoot from above so the entire dish is visible';

  @override
  String get cameraTip2 => 'Use good lighting and avoid strong backlight';

  @override
  String get cameraTip3 =>
      'Include a size reference (bottle cap, hand) to help estimate portions';

  @override
  String get cameraTip4 => 'Focus on one main dish per photo';

  @override
  String get cameraTip5 =>
      'Avoid shooting through glass or packaging that hides the food';

  @override
  String get cameraTip6 =>
      'Move closer for smaller items so AI can see details clearly';

  @override
  String get analysisBadge => 'ANALYSIS RESULT';

  @override
  String get editResultTooltip => 'Edit result';

  @override
  String get mealSectionLabel => 'MEAL';

  @override
  String get nutritionInfo => 'Nutrition facts';

  @override
  String get resultDisclaimer =>
      'Nutrition estimates may vary. You can edit values before saving.';

  @override
  String get savedToDiary => 'Saved to diary';

  @override
  String get savingEllipsis => 'Saving…';

  @override
  String get saveToDiary => 'Save to diary';

  @override
  String mealSavedToast(String name) {
    return 'Saved $name to diary.';
  }

  @override
  String get shareAnalysisFooter => 'Nutrition estimate · YakurtLife';

  @override
  String get sharePrepareFailed => 'Could not prepare the share image.';

  @override
  String get feedbackThanks =>
      'Thanks — your feedback helps improve food estimates.';

  @override
  String get feedbackQuestion => 'Was this estimate accurate?';

  @override
  String get needsCorrection => 'Needs correction';

  @override
  String get whatWasWrong => 'What was wrong?';

  @override
  String get reasonWrongFood => 'Wrong food';

  @override
  String get reasonPortion => 'Portion size';

  @override
  String get reasonNutrition => 'Nutrition values';

  @override
  String get feedbackSendFailed => 'Could not send feedback.';

  @override
  String get editEstimateTitle => 'Edit estimate';

  @override
  String get foodNameLabel => 'Food name';

  @override
  String get servingLabel => 'Serving';

  @override
  String get editValidationError =>
      'Please check the food name, serving, and nutrition values.';

  @override
  String get searchFoodOnline => 'Search food online';

  @override
  String get foodsHeading => 'Foods';

  @override
  String get onlineResults => 'Online results';

  @override
  String get noFoodFound =>
      'No food found. Try an English name or enter manually.';

  @override
  String get barcodeLookupTitle => 'Barcode lookup';

  @override
  String get barcodeInputLabel => 'Enter barcode number';

  @override
  String get lookupAction => 'Look up';

  @override
  String get barcodeNotFound => 'No product found with this barcode.';

  @override
  String get nutritionPer100g => 'Estimated nutrition per 100 g';

  @override
  String get servingRangeError => 'Enter a serving between 1 and 3000 g.';

  @override
  String get addToDiary => 'Add to diary';

  @override
  String addedToMealToast(String food, String meal) {
    return 'Added $food to $meal';
  }

  @override
  String get voiceInputTip =>
      'Tap the search bar and use your keyboard microphone to dictate.';

  @override
  String get fastingSubtitle => 'Track your eating and fasting windows';

  @override
  String get fastingActiveBadge => 'FASTING NOW';

  @override
  String get fastingPlanBadge => 'TODAY’S PLAN';

  @override
  String get fastedLabel => 'fasted';

  @override
  String get fastingHoursLabel => 'fasting hours';

  @override
  String fastingWindowActive(String start, String end) {
    return 'Started $start  ·  Estimated end $end';
  }

  @override
  String fastingScheduleInfo(int fast, int eat) {
    return 'Schedule $fast:$eat  ·  Fast ${fast}h, eat ${eat}h';
  }

  @override
  String fastingSavedToast(String duration) {
    return 'Saved $duration fasting session';
  }

  @override
  String get endFasting => 'End fasting';

  @override
  String get startFasting => 'Start fasting';

  @override
  String get chooseFastingSchedule => 'Choose fasting schedule';

  @override
  String get fastingExampleHint =>
      'For example, 16:8 means fasting for 16 hours and eating within an 8-hour window.';

  @override
  String get fastingHistoryEmpty => 'Completed sessions will appear here.';

  @override
  String get fastingTipTitle => 'Start gently';

  @override
  String get fastingTipBody =>
      'Pick a window that fits your daily routine. Stop anytime if you feel unwell.';

  @override
  String get chooseDate => 'Choose date';

  @override
  String get activeDaysLabel => 'Active';

  @override
  String activeDaysCount(int count) {
    return '$count days';
  }

  @override
  String get greenDaysLabel => 'Green Days';

  @override
  String get shareSuccess => 'Share Your Success';

  @override
  String get noMealsRecordedDay => 'No meals recorded for this day.';

  @override
  String get viewDayDetails => 'View day details';

  @override
  String get noMealsForSlot => 'No food logged for this meal yet.';

  @override
  String get trackNow => 'Track now';

  @override
  String get addMore => 'Add more';

  @override
  String get shareToApps => 'Share to Locket / apps';

  @override
  String get activityCaloriesBurned => 'Activity calories burned';

  @override
  String get remainingCalories => 'Remaining calories';

  @override
  String get noNutritionDataDay => 'No nutrition data for this day yet.';

  @override
  String get noFoodLoggedYet => 'No food logged yet.';

  @override
  String get editServing => 'Edit serving';

  @override
  String get editServingHint =>
      'Adjust the amount. Calories and macros scale with it.';

  @override
  String get approximateWeight => 'Approximate weight';

  @override
  String get amount => 'Amount';

  @override
  String get unit => 'Unit';

  @override
  String get servingSaveFailed => 'Could not save the serving change.';

  @override
  String get unitEggs => 'Eggs';

  @override
  String get unitPieces => 'Pieces';

  @override
  String get unitCup => 'Cup';

  @override
  String get unitTbsp => 'Tablespoons';

  @override
  String get unitTsp => 'Teaspoons';

  @override
  String get streakAndDiamonds => 'Streak & diamonds';

  @override
  String get yourNextMilestone => 'Your next milestone';

  @override
  String get thisWeek => 'This week';

  @override
  String get todaysDiamondChests => 'Today’s diamond chests';

  @override
  String get chestsHint =>
      'Log breakfast, lunch or dinner to unlock a chest. Claim it to save your diamonds.';

  @override
  String get chestClaimedToast => '5 diamonds added to your shop balance!';

  @override
  String get streakShop => 'Streak shop';

  @override
  String get shieldAddedToast => 'Streak shield added to your inventory.';

  @override
  String get shieldLimitToast => 'You can keep up to 2 shields.';

  @override
  String get shieldNeedDiamondsToast => 'You need 60 diamonds to get a shield.';

  @override
  String get rewardsSyncNote =>
      'Rewards are synced to your account. A shield protects one missed day and is used automatically.';

  @override
  String get chestMorningTitle => 'Morning Boost Chest';

  @override
  String get chestMorningSub => 'Log breakfast to unlock.';

  @override
  String get chestMiddayTitle => 'Midday Balance Chest';

  @override
  String get chestMiddaySub => 'Log lunch or a snack to unlock.';

  @override
  String get chestEveningTitle => 'Evening Energy Chest';

  @override
  String get chestEveningSub => 'Log dinner to unlock.';

  @override
  String get dayStreak => 'day streak';

  @override
  String get loggedTodayTitle => 'You logged food today — keep it going!';

  @override
  String get trackFoodStreakTitle => 'Track a food to keep your streak alive!';

  @override
  String get loggedTodaySub => 'Come back tomorrow for another flame.';

  @override
  String get trackFoodStreakSub =>
      'One food entry a day keeps your flame glowing.';

  @override
  String get longestStreak => 'Longest streak';

  @override
  String milestoneDays(int target) {
    return '$target day milestone';
  }

  @override
  String reachTargetEarn(int target, int reward) {
    return 'Reach $target days to earn $reward diamonds';
  }

  @override
  String get claimed5Diamonds => 'Claimed · 5 diamonds';

  @override
  String get claim5Diamonds => 'Claim 5 diamonds';

  @override
  String get collected => 'Collected';

  @override
  String get locked => 'Locked';

  @override
  String get streakShield => 'Streak shield';

  @override
  String get streakShieldDesc => 'Protect your streak through one missed day.';

  @override
  String get owned => 'Owned';

  @override
  String get getAction => 'Get';

  @override
  String get accountAndGoals => 'Account & goals';

  @override
  String get settings => 'Settings';

  @override
  String get weightProgress => 'Weight progress';

  @override
  String get addFirstWeight => 'Add your first weight to follow progress';

  @override
  String get entries => 'entries';

  @override
  String get previous => 'Previous';

  @override
  String get weightSavedDevice => 'Weight is saved on this device.';

  @override
  String get dailyGoal => 'Daily goal';

  @override
  String get nutritionGoals => 'Nutrition goals';

  @override
  String get overview => 'Overview';

  @override
  String get aboutYakurtLife => 'About YakurtLife';

  @override
  String get yourNutritionCompanion => 'Your nutrition companion';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutOnDevice => 'Sign out on this device';

  @override
  String get updateWeight => 'Update weight';

  @override
  String get calorieGoal => 'Calorie goal';

  @override
  String get dailyCalories => 'Daily calories';

  @override
  String get signOutQuestion => 'Sign out?';

  @override
  String get signOutReenterHint =>
      'You can sign in again with Google any time.';

  @override
  String get stay => 'Stay';

  @override
  String get adminCenter => 'Admin Center';

  @override
  String get adminCenterSubtitle => 'Manage users and review product metrics';

  @override
  String get buddyTitle => 'Build healthy habits together';

  @override
  String get buddySubtitle => 'Invite a friend to follow your goals';

  @override
  String get inviteCopied => 'Invite copied';

  @override
  String get invite => 'Invite';

  @override
  String get inviteShareMessage =>
      'Track your nutrition with me on YakurtLife!';

  @override
  String get yakurtLifeAccount => 'YakurtLife account';

  @override
  String get googleConnected => 'Google connected';

  @override
  String get energy => 'Energy';

  @override
  String get foodsLogged => 'Foods logged';

  @override
  String get kcalToday => 'Kcal today';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsMyGoals => 'My goals';

  @override
  String get settingsDiaryWater => 'Diary & Water Tracker';

  @override
  String get settingsReminders => 'Reminders';

  @override
  String get settingsUnits => 'Units';

  @override
  String get settingsFoodCountry => 'Food Database Country';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsHelpFaq => 'Help & FAQ';

  @override
  String get needHelp => 'Need help?';

  @override
  String get contactSupport => 'Contact support at support@yakurtlife.com.';

  @override
  String get friendlyCompanion => 'Your friendly nutrition companion.';

  @override
  String get userId => 'User ID';

  @override
  String get emailAddress => 'Email address';

  @override
  String get subscription => 'Subscription';

  @override
  String get manageProPlan => 'Manage your YakurtLife Pro plan';

  @override
  String get resetSubtitle => 'Remove tracked data and start again';

  @override
  String get logOut => 'Log out';

  @override
  String get logOutSubtitle => 'Sign out of this account on this device';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountSubtitle =>
      'Permanently remove your account and data';

  @override
  String get resetAccountTitle => 'Reset account data?';

  @override
  String get resetAccountMessage =>
      'This removes your profile, meal diary, weight history, rewards, and scan usage. Your account and subscription stay active.';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountMessage =>
      'This permanently removes the account and all its data.';

  @override
  String get uploadProfilePhoto => 'Upload profile photo';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get city => 'City';

  @override
  String get sex => 'Sex';

  @override
  String get female => 'Female';

  @override
  String get male => 'Male';

  @override
  String get preferNotToSay => 'Prefer not to say';

  @override
  String get dietaryPreference => 'Dietary Preference';

  @override
  String get noPreference => 'No preference';

  @override
  String get vegetarian => 'Vegetarian';

  @override
  String get vegan => 'Vegan';

  @override
  String get glutenFree => 'Gluten free';

  @override
  String get dairyFree => 'Dairy free';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get notSet => 'Not set';

  @override
  String get height => 'Height';

  @override
  String get loseWeight => 'Lose weight';

  @override
  String get eatHealthier => 'Eat healthier';

  @override
  String get gainWeight => 'Gain weight';

  @override
  String get buildMuscle => 'Build muscle';

  @override
  String get startingWeight => 'Starting weight';

  @override
  String get goalWeight => 'Goal weight';

  @override
  String get activityLevel => 'Activity level';

  @override
  String get sedentary => 'Sedentary';

  @override
  String get light => 'Light';

  @override
  String get moderate => 'Moderate';

  @override
  String get active => 'Active';

  @override
  String get veryActive => 'Very active';

  @override
  String get weeklyGoal => 'Weekly goal';

  @override
  String get slowAndSteady => 'Slow and steady';

  @override
  String get balanced => 'Balanced';

  @override
  String get ambitious => 'Ambitious';

  @override
  String get stepsLabel => 'Steps';

  @override
  String get dailyCalorieGoal => 'Daily calorie goal';

  @override
  String get waterGoal => 'Water goal';

  @override
  String get waterGoalSub => 'Change your daily hydration target';

  @override
  String get diarySub => 'Meal history and daily nutrition totals';

  @override
  String get waterGoalMl => 'Water goal (ml)';

  @override
  String get waterGoalOz => 'Water goal (fl oz)';

  @override
  String get remindersEnabled => 'Reminders enabled';

  @override
  String get remindersMealsHint => 'Choose the meals you want to remember';

  @override
  String get reminderSchedule => 'Reminder schedule';

  @override
  String get reminderNotEnabled =>
      'Notification scheduling is not enabled in this app build yet.';

  @override
  String get unitsMetric => 'Metric · kg, cm, ml';

  @override
  String get unitsImperial => 'Imperial · lb, in, fl oz';

  @override
  String get chooseRecipeCountry =>
      'Choose the recipe database country used in Discover.';

  @override
  String get completeProfileFirst => 'Complete your profile first.';

  @override
  String get profileSaved => 'Profile saved.';

  @override
  String get welcomeToRecipes => 'Welcome to recipes!';

  @override
  String get recipesIntro1 =>
      'Transform your cooking experience into a delightful and rewarding adventure.';

  @override
  String get recipesIntro2 =>
      'Let’s start by answering a few quick questions about your cooking habits and preferences.';

  @override
  String get showMeRecipes => 'Show me recipes';

  @override
  String get cookingLevelQuestion => 'What is your cooking level?';

  @override
  String get cookingTimeQuestion => 'How much time do you have?';

  @override
  String get foodPrefQuestion => 'What kind of food do you prefer?';

  @override
  String get canChangePrefsAnytime =>
      'You can change these preferences any time.';

  @override
  String get wizardBeginner => 'Beginner';

  @override
  String get wizardBeginnerSub => 'I am learning the basics';

  @override
  String get wizardHomeCook => 'Home cook';

  @override
  String get wizardHomeCookSub => 'I cook familiar meals';

  @override
  String get wizardConfident => 'Confident';

  @override
  String get wizardConfidentSub => 'I enjoy trying new techniques';

  @override
  String get wizardUnder20 => 'Under 20 min';

  @override
  String get wizardUnder20Sub => 'Quick recipes';

  @override
  String get wizardUnder45 => 'Under 45 min';

  @override
  String get wizardUnder45Sub => 'A little more time';

  @override
  String get wizardAnyTime => 'Any time';

  @override
  String get wizardAnyTimeSub => 'No time limit';

  @override
  String get wizardShowAllSub => 'Show all recipes';

  @override
  String get wizardPlantForwardSub => 'Plant-forward ideas';

  @override
  String get wizardPlantBasedSub => 'Plant-based recipes';

  @override
  String get filterRecipes => 'Filter recipes';

  @override
  String get filterMetadataNote =>
      'Filters match available recipe titles, categories, and ingredients.';

  @override
  String seeRecipesCount(int count) {
    return 'See $count recipes';
  }

  @override
  String get groceryList => 'Grocery list';

  @override
  String get clearAll => 'Clear all';

  @override
  String get emptyGroceryHint =>
      'Add ingredients from a recipe to see them here.';

  @override
  String itemsCheckedCount(int checked, int total) {
    return '$checked of $total items checked';
  }

  @override
  String get removeItem => 'Remove item';

  @override
  String get finishShopping => 'Finish shopping · remove checked';

  @override
  String get searchRecipesHint => 'Search recipes around the world';

  @override
  String get findRecipesFromPhoto => 'Find recipes from an ingredient photo';

  @override
  String get discover => 'Discover';

  @override
  String get myFavorites => 'My Favorites';

  @override
  String get popularCategories => 'Popular Categories';

  @override
  String get exploreByCountry => 'Explore by country';

  @override
  String recipeDatabaseLabel(String country) {
    return 'Recipe database: $country';
  }

  @override
  String recipesFromCountry(String country) {
    return 'Recipes from $country';
  }

  @override
  String get searchResults => 'Search results';

  @override
  String get noFavoriteRecipes => 'No favorite recipes yet.';

  @override
  String get noRecipesFound => 'No recipes found.';

  @override
  String get themealdbFooter =>
      'Recipe data by TheMealDB · nutrition values are not supplied for every recipe.';

  @override
  String get recipeCatalogError =>
      'Could not reach the recipe catalog. Check your internet connection.';

  @override
  String get recipeLoadError => 'Could not load these recipes. Try again.';

  @override
  String get recipeCategoryError => 'Could not load this category. Try again.';

  @override
  String get recipeSearchError => 'Online search is temporarily unavailable.';

  @override
  String get recipeDetailsUnavailable => 'Recipe details are unavailable.';

  @override
  String get translatingRecipe => 'Translating recipe…';

  @override
  String get translationUnavailable =>
      'Translation unavailable; showing the original.';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get cookingSteps => 'Cooking steps';

  @override
  String get sourceLabel => 'Source';

  @override
  String get addIngredientsToBasket => 'Add ingredients to basket';

  @override
  String get addIngredientsToGrocery => 'Add ingredients to grocery list';

  @override
  String get ingredientsAddedToast => 'Ingredients added to your grocery list.';

  @override
  String get recipeDetailsAction => 'Recipe details';

  @override
  String get addFavoriteTooltip => 'Add favorite';

  @override
  String get removeFavoriteTooltip => 'Remove favorite';

  @override
  String get themealdbDetailNote =>
      'Recipe instructions provided by TheMealDB. Nutrition information may not be available.';

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get recipesFromIngredients => 'Recipes from your ingredients';

  @override
  String get iCanSee => 'I can see';

  @override
  String get aiRecipeDisclaimer =>
      'Nutrition is an AI estimate. Double-check ingredients and cooking instructions before preparing.';

  @override
  String get filterGroupPrep => 'Preparation Method';

  @override
  String get filterGroupDiets => 'Diets';

  @override
  String get filterGroupOther => 'Other';

  @override
  String get catChicken => 'Chicken';

  @override
  String get catSeafood => 'Seafood';

  @override
  String get catSnack => 'Snack';

  @override
  String get catDessert => 'Dessert';

  @override
  String get catSalad => 'Salad';

  @override
  String get catShake => 'Shake';

  @override
  String get catSoup => 'Soup';

  @override
  String get catSmoothie => 'Smoothie';

  @override
  String get prepQuick => 'Quickly Prepared';

  @override
  String get prepOnTheGo => 'On the Go';

  @override
  String get prepFewIngredients => 'Few Ingredients';

  @override
  String get prepBaking => 'Baking';

  @override
  String get prepCasserole => 'Casserole';

  @override
  String get prepEasy => 'Easy';

  @override
  String get prepBasic => 'Basic';

  @override
  String get dietLowCarb => 'Low Carb';

  @override
  String get dietLowFat => 'Low Fat';

  @override
  String get dietHighProtein => 'High Protein';

  @override
  String get dietHighFiber => 'High Fiber';

  @override
  String get dietCleanEating => 'Clean Eating';

  @override
  String get dietKetogenic => 'Ketogenic';

  @override
  String get dietPescatarian => 'Pescatarian';

  @override
  String get dietSugarFree => 'Sugar Free';

  @override
  String get dietLactoseFree => 'Lactose Free';

  @override
  String get dietGlutenFree => 'Gluten Free';

  @override
  String get dietDetox => 'Detox';

  @override
  String get ingVegetables => 'Vegetables';

  @override
  String get ingFruits => 'Fruits';

  @override
  String get ingMeat => 'Meat';

  @override
  String get ingFish => 'Fish';

  @override
  String get ingSweet => 'Sweet';

  @override
  String get otherChristmas => 'Christmas';

  @override
  String get countryAmerican => 'American';

  @override
  String get countryBritish => 'British';

  @override
  String get countryCanadian => 'Canadian';

  @override
  String get countryChinese => 'Chinese';

  @override
  String get countryCroatian => 'Croatian';

  @override
  String get countryDutch => 'Dutch';

  @override
  String get countryEgyptian => 'Egyptian';

  @override
  String get countryFilipino => 'Filipino';

  @override
  String get countryFrench => 'French';

  @override
  String get countryGreek => 'Greek';

  @override
  String get countryIndian => 'Indian';

  @override
  String get countryIrish => 'Irish';

  @override
  String get countryItalian => 'Italian';

  @override
  String get countryJamaican => 'Jamaican';

  @override
  String get countryJapanese => 'Japanese';

  @override
  String get countryKenyan => 'Kenyan';

  @override
  String get countryMalaysian => 'Malaysian';

  @override
  String get countryMexican => 'Mexican';

  @override
  String get countryMoroccan => 'Moroccan';

  @override
  String get countryPolish => 'Polish';

  @override
  String get countryPortuguese => 'Portuguese';

  @override
  String get countryRussian => 'Russian';

  @override
  String get countrySpanish => 'Spanish';

  @override
  String get countryThai => 'Thai';

  @override
  String get countryTunisian => 'Tunisian';

  @override
  String get countryTurkish => 'Turkish';

  @override
  String get countryUkrainian => 'Ukrainian';

  @override
  String get countryVietnamese => 'Vietnamese';

  @override
  String get yakurtLifePro => 'YakurtLife Pro';

  @override
  String get proHeroTitle => 'A little more support for your goals';

  @override
  String get proHeroSubtitle =>
      'Simple nutrition tracking, with more room to grow.';

  @override
  String get monthlyPlan => 'Monthly plan';

  @override
  String get cancelAnytime => 'Cancel anytime';

  @override
  String get perMonth => '/ month';

  @override
  String get targetPriceNote =>
      'Target price. Google Play will show your local price when billing is set up.';

  @override
  String get proFeatureScansTitle => '30 AI food scans each day';

  @override
  String proFeatureScansSub(int count) {
    return 'Free includes $count scans per day.';
  }

  @override
  String get proFeatureRecipesTitle => 'Recipes in your language';

  @override
  String get proFeatureRecipesSub =>
      'Keep translations and nutrition guidance together.';

  @override
  String get proFeatureRestoreTitle => 'Restore across devices';

  @override
  String get proFeatureRestoreSub => 'Pro follows your YakurtLife account.';

  @override
  String get proIsActive => 'Pro is active';

  @override
  String get subscriptionVerified => 'Subscription verified';

  @override
  String proAccessThrough(String date) {
    return 'Access through $date';
  }

  @override
  String get playBillingUnavailable =>
      'Google Play billing is unavailable on this device.';

  @override
  String get playSubUnavailable =>
      'The subscription is not available yet. It must be created in Play Console and installed from a Play testing track.';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get playBillingFooter =>
      'Subscription billed monthly by Google Play. The price shown by Google Play at checkout applies. Manage or cancel it from your Google Play subscriptions.';

  @override
  String get playCouldNotStart => 'Google Play could not start the purchase.';

  @override
  String get playPending => 'Purchase pending in Google Play.';

  @override
  String get proActivated => 'YakurtLife Pro is active.';

  @override
  String get purchaseFailed => 'Purchase failed.';

  @override
  String get adminUnavailable =>
      'Admin access is unavailable for this account.';

  @override
  String get adminNoPermissions => 'No admin permissions are assigned.';

  @override
  String get adminAiFeedback => 'AI feedback';

  @override
  String get adminUsers => 'Users';

  @override
  String get adminAudit => 'Audit';

  @override
  String get adminLast30Days => 'Last 30 days';

  @override
  String get adminTotalUsers => 'Total users';

  @override
  String get adminNewUsers => 'New users';

  @override
  String get adminAiScans => 'AI scans';

  @override
  String get adminScansToday => 'Scans today';

  @override
  String get adminFeedbackResponses => 'Feedback responses';

  @override
  String get adminAccuracyFeedback => 'Accuracy feedback';

  @override
  String get adminProSubscribers => 'Pro subscribers';

  @override
  String get adminProConversion => 'Pro conversion';

  @override
  String get adminAggregatedNote =>
      'Metrics are aggregated. Personal meal and weight records are not shown here.';

  @override
  String get adminResponses => 'Responses';

  @override
  String get adminMarkedAccurate => 'Marked accurate';

  @override
  String get adminReportedIssue => 'Reported issue';

  @override
  String get adminNoIssues => 'No issue reports in this period.';

  @override
  String get adminAggregateFeedbackNote =>
      'Only aggregate feedback is shown; individual users and meals are not exposed.';

  @override
  String get adminDisableAccount => 'Disable account';

  @override
  String get adminEnableAccount => 'Enable account';

  @override
  String get adminSearchHint => 'Search name or email';

  @override
  String get adminLoadError => 'Could not load this admin view.';

  @override
  String get shareFreshStart => 'A fresh start, one meal at a time.';

  @override
  String get shareTrackedWith => 'Tracked with YakurtLife';

  @override
  String get shareCelebrateHeading => 'A day worth celebrating';

  @override
  String shareSuccessSub(String date, int activeDays) {
    return '$date · $activeDays active days';
  }

  @override
  String shareSuccessFooter(int meals, int greenDays, String weightChange) {
    return '$meals meals · $greenDays green days · $weightChange kg · YakurtLife';
  }

  @override
  String get shareMyProgress => 'My YakurtLife progress';

  @override
  String get shareDefaultQuote => 'A delicious day begins with small choices';

  @override
  String shareKcalGoal(int goal) {
    return 'kcal / $goal kcal goal';
  }

  @override
  String shareAboveGoal(int diff) {
    return '$diff kcal above';
  }

  @override
  String shareToGoal(int diff) {
    return '$diff kcal to goal';
  }

  @override
  String get shareTodaysPlate => 'TODAY’S PLATE';

  @override
  String get syncPendingBadge => 'Pending sync';

  @override
  String get syncFailedBadge => 'Sync failed';

  @override
  String syncBannerPending(int count) {
    return '$count changes pending sync';
  }

  @override
  String get syncBannerSyncing => 'Syncing changes...';

  @override
  String syncBannerFailed(int count) {
    return '$count items failed to sync';
  }

  @override
  String get syncBannerPausedAuth => 'Sign in again to resume syncing';

  @override
  String get syncNowAction => 'Sync now';

  @override
  String get syncReviewAction => 'Review';

  @override
  String get syncFailedSheetTitle => 'Items that failed to sync';

  @override
  String get syncDiscardAction => 'Discard';

  @override
  String get syncFailedItemHint =>
      'The server rejected this item. You can retry or discard it.';

  @override
  String get barcodeScannerTitle => 'Scan barcode';

  @override
  String get barcodeScannerHint => 'Point your camera at a food barcode';

  @override
  String get barcodeEnterManually => 'Enter code manually';

  @override
  String get barcodeToggleFlash => 'Toggle flash';

  @override
  String get barcodeCameraDenied =>
      'Camera permission is required to scan barcodes. You can still enter the code manually.';

  @override
  String get barcodeCameraPermanentlyDenied =>
      'Camera permission was permanently denied. Open Settings to enable it, or enter the barcode manually.';

  @override
  String get openSettingsAction => 'Open Settings';

  @override
  String get barcodeMissingNutrition =>
      'This product was found, but its nutrition data is incomplete on OpenFoodFacts. You can enter the values manually.';

  @override
  String barcodeNotFoundManualHint(String code) {
    return 'No product matched code $code. You can enter this food manually.';
  }

  @override
  String get enterFoodManually => 'Enter food manually';

  @override
  String get manualFoodTitle => 'Add food manually';

  @override
  String nutritionPerServing(String serving) {
    return 'Per serving ($serving)';
  }

  @override
  String get nutritionUnitPer100g => 'Per 100 g';

  @override
  String get nutritionUnitPerServing => 'Per serving';

  @override
  String get servingsCountLabel => 'Number of servings';

  @override
  String get nutritionMissingValue => 'Not listed';

  @override
  String get reminderPermissionDenied =>
      'Notification permission is off. Allow notifications to receive daily meal reminders.';

  @override
  String get reminderPermissionPermanentlyDenied =>
      'Notification permission is blocked in system settings. Open Settings to allow reminders.';

  @override
  String get reminderActiveSummary =>
      'Daily meal reminders are scheduled (approximate delivery time).';

  @override
  String get reminderChannelName => 'Meal reminders';

  @override
  String get reminderChannelDesc =>
      'Daily reminders to log your meals in YakurtLife';

  @override
  String get reminderBreakfastTitle => 'Time for breakfast';

  @override
  String get reminderBreakfastBody =>
      'Log your breakfast in YakurtLife to keep your nutrition on track.';

  @override
  String get reminderLunchTitle => 'Time for lunch';

  @override
  String get reminderLunchBody =>
      'Don\'t forget to log your lunch in YakurtLife.';

  @override
  String get reminderDinnerTitle => 'Time for dinner';

  @override
  String get reminderDinnerBody =>
      'Log your dinner in YakurtLife to finish today\'s diary.';

  @override
  String reminderTimeLabel(String time) {
    return 'Daily at $time';
  }

  @override
  String get voiceListening => 'Listening… speak a food name';

  @override
  String get voiceStopAction => 'Stop';

  @override
  String get voiceUnavailable =>
      'Voice search is not available for this language on your device.';

  @override
  String get voiceMicDenied =>
      'Microphone permission is required for voice search.';

  @override
  String get voiceMicPermanentlyDenied =>
      'Microphone permission was permanently denied. Open Settings to enable voice search.';

  @override
  String get voiceTimeout =>
      'Didn\'t catch anything. Try speaking closer to the microphone.';

  @override
  String get voiceError =>
      'Voice search stopped unexpectedly. Please try again.';

  @override
  String get chartsProgressTitle => 'Progress charts';

  @override
  String get chartRange7Days => '7 days';

  @override
  String get chartRange30Days => '30 days';

  @override
  String get chartWeightTrendTitle => 'Weight trend';

  @override
  String get chartWeightEmptyTitle => 'Not enough dated weight entries';

  @override
  String get chartWeightEmptyBody =>
      'Log at least 2 weigh-ins with dates to view your trend. Legacy entries without dates are excluded.';

  @override
  String chartWeightSemantics(int count, String latest) {
    return 'Weight trend chart with $count dated entries, latest $latest kg.';
  }

  @override
  String get chartCaloriesTitle => 'Calories & macros';

  @override
  String chartGoalLineLabel(String kcal) {
    return 'Goal: $kcal kcal';
  }

  @override
  String get chartCaloriesEmptyTitle => 'No nutrition data in this period';

  @override
  String get chartCaloriesEmptyBody =>
      'Log meals to see your daily calories and macro breakdown here.';

  @override
  String chartCaloriesSemantics(int days, String avg, String goal) {
    return 'Calorie chart for the last $days days. Average $avg kcal per logged day versus your $goal kcal goal.';
  }

  @override
  String get chartMacrosBreakdown => 'Average macros (logged days)';

  @override
  String chartTargetWeightLabel(String weight) {
    return 'Target: $weight kg';
  }

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSexAgeTitle => 'Sex & age';

  @override
  String get onboardingSexAgeSubtitle =>
      'Used only to calculate a safe daily calorie target.';

  @override
  String get onboardingHeightWeightTitle => 'Height & current weight';

  @override
  String get onboardingHeightWeightSubtitle =>
      'Used to estimate daily energy needs. Editable anytime in Settings.';

  @override
  String get onboardingPaceSectionTitle => 'Weekly pace';

  @override
  String get onboardingNameSkipHint =>
      'Optional — you can skip or change this anytime in Settings.';

  @override
  String get tryWithoutSignIn => 'Try without signing in';

  @override
  String get guestModeBadge => 'Guest mode';

  @override
  String get guestDefaultName => 'Guest';

  @override
  String get guestLocalOnlyTitle => 'Stored on this device only';

  @override
  String get guestLocalOnlyNotice =>
      'Your Guest data is saved only on this device and will be lost if you uninstall the app. Sign in with Google anytime to back it up.';

  @override
  String get guestBannerCompact => 'Guest mode · Saved on this device only';

  @override
  String get guestSignInToBackup => 'Sign in to back up';

  @override
  String get guestSignInAction => 'Sign in with Google';

  @override
  String guestFeatureRequiresAccountTitle(String feature) {
    return 'Sign in to use $feature';
  }

  @override
  String get guestFeatureRequiresAccountBody =>
      'This feature requires a YakurtLife account. Sign in with Google to unlock it and back up your local diary.';

  @override
  String get guestFeatureAiScan => 'AI photo scan';

  @override
  String get guestFeatureRewards => 'Streaks & Rewards';

  @override
  String get guestFeaturePro => 'YakurtLife Pro';

  @override
  String get guestFeatureRecipePhoto => 'AI recipes from photo';

  @override
  String get guestMergedServerProfileKept =>
      'Signed in! Your existing account profile was kept instead of the Guest profile. You can update it in Settings.';

  @override
  String get guestMergedSuccess =>
      'Signed in! Your Guest data has been moved to your account and queued to sync.';

  @override
  String get guestMergeFailed =>
      'Could not link your Guest data right now. Your local Guest data is still safe on this device.';

  @override
  String get guestOpenProfileSettings => 'Open Settings';

  @override
  String get guestClearDataTitle => 'Clear Guest data';

  @override
  String get guestClearDataSubtitle =>
      'Remove all local Guest diary data on this device';

  @override
  String get guestClearDataMessage =>
      'All meals, weights, water, and activities saved in Guest mode on this device will be permanently removed.';
}
