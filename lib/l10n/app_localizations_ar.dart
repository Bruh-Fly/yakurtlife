// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'YakurtLife';

  @override
  String get navDiary => 'يومياتي';

  @override
  String get navRecipes => 'الوصفات';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get navPro => 'برو';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get summary => 'الملخص';

  @override
  String get details => 'التفاصيل';

  @override
  String get eaten => 'المتناول';

  @override
  String get remaining => 'المتبقي';

  @override
  String get burned => 'المحروق';

  @override
  String get nutrition => 'التغذية';

  @override
  String get more => 'المزيد';

  @override
  String get breakfast => 'الإفطار';

  @override
  String get lunch => 'الغداء';

  @override
  String get dinner => 'العشاء';

  @override
  String get snacks => 'وجبات خفيفة';

  @override
  String get calories => 'السعرات';

  @override
  String get protein => 'البروتين';

  @override
  String get carbs => 'الكربوهيدرات';

  @override
  String get carbohydrates => 'الكربوهيدرات';

  @override
  String get fat => 'الدهون';

  @override
  String get totalFat => 'إجمالي الدهون';

  @override
  String get kcal => 'سعرة';

  @override
  String get kcalPerDay => 'سعرة / يوم';

  @override
  String get goal => 'الهدف';

  @override
  String get meals => 'الوجبات';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get confirm => 'تأكيد';

  @override
  String get close => 'إغلاق';

  @override
  String get retry => 'أعد المحاولة';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get add => 'إضافة';

  @override
  String get apply => 'تطبيق';

  @override
  String get done => 'تم';

  @override
  String doneCount(int count) {
    return 'تم · تمت إضافة $count';
  }

  @override
  String get back => 'رجوع';

  @override
  String get continueBtn => 'متابعة';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get update => 'تحديث';

  @override
  String get search => 'بحث';

  @override
  String get camera => 'الكاميرا';

  @override
  String get barcode => 'الباركود';

  @override
  String get voiceText => 'صوت/نص';

  @override
  String get share => 'مشاركة';

  @override
  String get preparingShare => 'جارٍ تجهيز المشاركة…';

  @override
  String get errorTitle => 'خطأ';

  @override
  String get loadingEllipsis => 'جارٍ التحميل…';

  @override
  String get notSignedIn => 'غير مسجل الدخول';

  @override
  String get yes => 'نعم';

  @override
  String get other => 'أخرى';

  @override
  String get stepsUnit => 'خطوات';

  @override
  String get daysUnit => 'أيام';

  @override
  String get minUnit => 'دقيقة';

  @override
  String get cupsUnit => 'أكواب';

  @override
  String get activeStatus => 'نشط';

  @override
  String get disabledStatus => 'معطّل';

  @override
  String get errorDefault => 'حدث خطأ أثناء الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get errorTimeout =>
      'استغرق الخادم وقتًا طويلاً للاستجابة. يرجى المحاولة بعد قليل.';

  @override
  String get errorNetwork =>
      'تعذر الوصول إلى الخادم. تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get errorUnauthorized =>
      'انتهت صلاحية جلستك. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get errorRateLimited =>
      'لقد استنفدت حد تحليل الطعام اليومي. ستتوفر عمليات مسح جديدة عند منتصف الليل.';

  @override
  String get errorImageTooLarge =>
      'يجب أن يكون حجم الصورة أقل من 150 كيلوبايت.';

  @override
  String get errorProfileUnavailable => 'الملف الشخصي غير متاح.';

  @override
  String get signInFailed => 'فشل تسجيل الدخول. يرجى المحاولة مرة أخرى.';

  @override
  String get noSavedProfileFound =>
      'لم يتم العثور على ملف محفوظ لهذا الحساب. تحقق من حساب Google أو اتصال الإنترنت وحاول مرة أخرى.';

  @override
  String get welcomeHeadline => 'تغذية متوازنة،\nمتوافقة مع هدفك.';

  @override
  String get welcomeSubtitle => 'سجّل وجباتك وتابع تغذيتك كل يوم.';

  @override
  String get welcomeBenefitPhoto => 'حلّل الوجبات من الصور';

  @override
  String get welcomeBenefitMacros => 'تابع السعرات والمغذيات الكبرى';

  @override
  String get welcomeBenefitGoals => 'أهداف مخصصة لك';

  @override
  String get welcomeHaveAccount => 'لدي حساب بالفعل';

  @override
  String onboardingStepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get onboardingPrivacyHint =>
      'تُستخدم هذه المعلومات فقط لتخصيص أهدافك.';

  @override
  String get onboardingEyebrowGoal => 'الهدف';

  @override
  String get onboardingEyebrowRate => 'الوتيرة';

  @override
  String get onboardingEyebrowBody => 'معلومات الجسم';

  @override
  String get onboardingEyebrowTarget => 'هدفك';

  @override
  String get onboardingEyebrowActivity => 'النشاط';

  @override
  String get onboardingEyebrowDiet => 'العادات الغذائية';

  @override
  String get onboardingEyebrowMeals => 'جدول الوجبات';

  @override
  String get onboardingEyebrowRecovery => 'التعافي';

  @override
  String get onboardingEyebrowPersonal => 'تخصيص';

  @override
  String get onboardingGoalTitle => 'ما الذي ترغب في تحقيقه؟';

  @override
  String get onboardingGoalSubtitle => 'سنخصص خطتك بناءً على هدفك.';

  @override
  String get onboardingRateTitle => 'بأي سرعة ترغب في التقدم؟';

  @override
  String get onboardingRateSubtitle =>
      'هذا التقدير مجرد نقطة بداية، ويمكنك تعديله لاحقًا.';

  @override
  String get onboardingSexTitle => 'ما هو جنسك البيولوجي؟';

  @override
  String get onboardingSexSubtitle =>
      'يساعد هذا في تقدير احتياجاتك اليومية من الطاقة بدقة أكبر.';

  @override
  String get onboardingNameTitle => 'ماذا نناديك؟';

  @override
  String get onboardingNameSubtitle => 'سيظهر اسمك في التحية وخطتك.';

  @override
  String get onboardingNameLabel => 'اسمك';

  @override
  String get onboardingNameHint => 'أدخل اسمك';

  @override
  String get onboardingWelcomeGreeting => 'مرحبًا،';

  @override
  String get onboardingWelcomePlain => 'مرحبًا';

  @override
  String get onboardingWelcomeMessage =>
      'لنكمل بعض التفاصيل السريعة لإنشاء خطتك المخصصة.';

  @override
  String get onboardingAgeTitle => 'كم عمرك؟';

  @override
  String get onboardingAgeSubtitle =>
      'يؤثر العمر على كمية الطاقة التي يستهلكها جسمك.';

  @override
  String get onboardingAgeUnit => 'سنة';

  @override
  String get onboardingHeightTitle => 'ما هو طولك؟';

  @override
  String get onboardingHeightSubtitle => 'اضبط الشريط لأقرب قياس.';

  @override
  String get onboardingWeightTitle => 'ما هو وزنك الحالي؟';

  @override
  String get onboardingWeightSubtitle => 'يُستخدم كنقطة بداية لمتابعة تقدمك.';

  @override
  String get onboardingTargetWeightTitle => 'ما هو وزنك المستهدف؟';

  @override
  String get onboardingTargetWeightSubtitle => 'يمكنك تغيير هدفك في أي وقت.';

  @override
  String get onboardingActivityTitle => 'ما هو مستوى نشاطك اليومي؟';

  @override
  String get onboardingActivitySubtitle =>
      'اختر المستوى الأقرب لروتينك الأسبوعي.';

  @override
  String get onboardingDietTitle => 'هل تتبع نظامًا غذائيًا خاصًا؟';

  @override
  String get onboardingDietSubtitle => 'اختر الأنسب لك.';

  @override
  String get onboardingMealsTitle => 'كم وجبة تتناول عادةً في اليوم؟';

  @override
  String get onboardingMealsSubtitle =>
      'ستوزع خطتك السعرات اليومية على هذه الوجبات.';

  @override
  String get onboardingExerciseTitle => 'كم مرة تمارس الرياضة؟';

  @override
  String get onboardingExerciseSubtitle => 'متوسط الجلسات في الأسبوع.';

  @override
  String get onboardingSleepTitle => 'كم ساعة تنام عادةً؟';

  @override
  String get onboardingSleepSubtitle =>
      'يساعد النوم على التعافي وتجديد الطاقة.';

  @override
  String get optGoalLoseDetail => 'تقليل الدهون بوتيرة مستدامة';

  @override
  String get optGoalMaintain => 'الحفاظ على الوزن';

  @override
  String get optGoalMaintainDetail => 'تناول وجبات متوازنة كل يوم';

  @override
  String get optGoalGainDetail => 'زيادة الوزن بطريقة صحية';

  @override
  String get optRateSlow => 'بطيء';

  @override
  String get optRateSlowDetail => 'تعديلات صغيرة سهلة الاستمرار';

  @override
  String get optRateModerate => 'متوازن';

  @override
  String get optRateModerateDetail => 'توازن بين التقدم والعادات';

  @override
  String get optRateFast => 'أسرع';

  @override
  String get optRateFastDetail => 'تعديل يومي أكبر';

  @override
  String get optSexFemaleDetail => 'يستخدم معادلة الإناث الفسيولوجية';

  @override
  String get optSexMaleDetail => 'يستخدم معادلة الذكور الفسيولوجية';

  @override
  String get optActSedentaryDetail => 'جلوس أغلب الوقت، قليل التمرين';

  @override
  String get optActLightDetail => 'تمرين 1–3 أيام أسبوعيًا';

  @override
  String get optActModerateDetail => 'تمرين 3–5 أيام أسبوعيًا';

  @override
  String get optActActiveDetail => 'تمرين مكثف 6–7 أيام أسبوعيًا';

  @override
  String get optActVeryActiveDetail => 'عمل بدني وتدريب منتظم';

  @override
  String get optDietNoneDetail => 'أتناول أطعمة متنوعة';

  @override
  String get optDietVegetarianDetail => 'بدون لحوم';

  @override
  String get optDietVeganDetail => 'بدون منتجات حيوانية';

  @override
  String get optDietGlutenFreeDetail => 'الحد من القمح والغلوتين';

  @override
  String get optDietDairyFreeDetail => 'تجنب الحليب ومنتجات الألبان';

  @override
  String get optMeals2 => 'وجبتان';

  @override
  String get optMeals2Detail => 'وجبات أكبر';

  @override
  String get optMeals3 => '3 وجبات';

  @override
  String get optMeals3Detail => 'إفطار وغداء وعشاء';

  @override
  String get optMeals4 => '4 وجبات';

  @override
  String get optMeals4Detail => 'موزعة بالتساوي خلال اليوم';

  @override
  String get optMeals5 => '5 وجبات أو أكثر';

  @override
  String get optMeals5Detail => 'وجبات صغيرة متعددة';

  @override
  String get optExNever => 'نادرًا';

  @override
  String get optExNeverDetail => 'لا يوجد روتين ثابت بعد';

  @override
  String get optEx12 => '1–2 جلسة';

  @override
  String get optEx12Detail => 'تمارين أحيانًا';

  @override
  String get optEx34 => '3–4 جلسات';

  @override
  String get optEx34Detail => 'روتين منتظم';

  @override
  String get optEx5Plus => '5 جلسات أو أكثر';

  @override
  String get optEx5PlusDetail => 'تدريب متكرر';

  @override
  String get optSleepLess6 => 'أقل من 6 ساعات';

  @override
  String get optSleepLess6Detail => 'سهر متكرر أو نوم قصير';

  @override
  String get optSleep67 => '6–7 ساعات';

  @override
  String get optSleep67Detail => 'مدة نوم متوسطة';

  @override
  String get optSleep78 => '7–8 ساعات';

  @override
  String get optSleep78Detail => 'النطاق الأكثر شيوعًا';

  @override
  String get optSleep8Plus => 'أكثر من 8 ساعات';

  @override
  String get optSleep8PlusDetail => 'مدة راحة أطول';

  @override
  String get planEyebrow => 'خطتك';

  @override
  String planReadyTitle(String name) {
    return '$name، خطتك جاهزة';
  }

  @override
  String planGoalPaceSubtitle(String goal, String rate) {
    return '$goal · وتيرة $rate';
  }

  @override
  String get planEnergyTarget => 'هدف الطاقة';

  @override
  String get planNutritionTarget => 'هدف التغذية';

  @override
  String get planMealSplitTitle => 'توزيع الوجبات المقترح';

  @override
  String get morningSnack => 'وجبة خفيفة صباحية';

  @override
  String get afternoonSnack => 'وجبة خفيفة مسائية';

  @override
  String get planSafetyMaintenance =>
      'تم إبقاء هدف السعرات عند مستوى الثبات حفاظًا على صحتك.';

  @override
  String planSafetyFloor(int calories) {
    return 'تم إبقاء الهدف عند الحد الأدنى الآمن ($calories سعرة/يوم) لتجنب العجز المفرط.';
  }

  @override
  String get planDisclaimer =>
      'هذا تقدير أولي. يمكنك تعديله حسب شعورك وتوجيه المختصين عند الحاجة.';

  @override
  String get continueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get signInSaveHint => 'سجّل الدخول لحفظ ملفك ومزامنة يومياتك.';

  @override
  String get history => 'السجل';

  @override
  String get foodDiary => 'سجل الطعام';

  @override
  String foodsCount(int count) {
    return '$count أطعمة';
  }

  @override
  String get noFoodToday => 'لم تسجل طعامًا اليوم بعد';

  @override
  String get noFoodThisDay => 'لم يتم تسجيل طعام في هذا اليوم';

  @override
  String get tapPlusFirstMeal => 'اضغط على + في التغذية لتسجيل وجبتك الأولى.';

  @override
  String get couldNotDeleteMeal =>
      'تعذر حذف الوجبة. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get chooseDiaryDate => 'اختر تاريخ اليوميات';

  @override
  String openMealTooltip(String meal) {
    return 'فتح $meal';
  }

  @override
  String addMealTooltip(String meal) {
    return 'إضافة إلى $meal';
  }

  @override
  String get measurements => 'القياسات';

  @override
  String get weight => 'الوزن';

  @override
  String get weightGoal => 'الوزن المستهدف';

  @override
  String get dailyTargetAdjustsWeight => 'يتعدل الهدف اليومي تلقائيًا مع وزنك';

  @override
  String get decreaseWeightTooltip => 'إنقاص 0.1 كجم';

  @override
  String get increaseWeightTooltip => 'زيادة 0.1 كجم';

  @override
  String get fasting => 'الصيام';

  @override
  String get fastingPromoDesc =>
      'أدر روتين الصيام الخاص بك وخطط لفتراتك وتابعها.';

  @override
  String get goToFasting => 'ابدأ الصيام';

  @override
  String get water => 'الماء';

  @override
  String waterCupSemantic(int index, int total) {
    return 'كوب ماء $index من $total';
  }

  @override
  String get activities => 'الأنشطة';

  @override
  String get kcalBurned => 'سعرة محروقة';

  @override
  String get connect => 'اتصال';

  @override
  String get trackStepsManually => 'تسجيل الخطوات يدويًا';

  @override
  String get healthConnectDenied => 'لم يتم منح إذن Health Connect.';

  @override
  String healthConnectSynced(int steps) {
    return 'تمت مزامنة $steps خطوة من Health Connect.';
  }

  @override
  String get healthConnectSetupHint =>
      'ثبّت Health Connect وأعدّه، ثم اربط تطبيقات مثل Samsung Health بداخله.';

  @override
  String get addActivity => 'إضافة نشاط';

  @override
  String get custom => 'مخصص';

  @override
  String get searchActivities => 'ابحث عن الأنشطة';

  @override
  String get addPersonalActivity => 'إضافة نشاط شخصي';

  @override
  String get activityName => 'اسم النشاط';

  @override
  String get duration => 'المدة';

  @override
  String get distance => 'المسافة';

  @override
  String get note => 'ملاحظة';

  @override
  String get howWasYourDay => 'كيف كان يومك؟';

  @override
  String get addNote => 'إضافة ملاحظة';

  @override
  String get addANote => 'اكتب ملاحظة';

  @override
  String get saveNote => 'حفظ الملاحظة';

  @override
  String get trackFeelings => 'تابع صحتك ومشاعرك';

  @override
  String get mood1 => 'ليس جيدًا';

  @override
  String get mood2 => 'عادي';

  @override
  String get mood3 => 'جيد';

  @override
  String get mood4 => 'جيد جدًا';

  @override
  String get mood5 => 'ممتاز';

  @override
  String get deleteMealTitle => 'حذف الطعام؟';

  @override
  String deleteMealConfirm(String name) {
    return 'إزالة «$name» من يومياتك؟';
  }

  @override
  String get cameraTitle => 'ماسح الطعام';

  @override
  String get cameraNoDevice => 'لم يتم العثور على كاميرا على هذا الجهاز.';

  @override
  String get cameraPermissionDenied =>
      'يحتاج YakurtLife إلى إذن الكاميرا. يرجى تفعيله من إعدادات الجهاز.';

  @override
  String get cameraOpenFailed => 'تعذر فتح الكاميرا على هذا الجهاز.';

  @override
  String get cameraOpening => 'جارٍ فتح الكاميرا…';

  @override
  String get cameraNotReady =>
      'الكاميرا غير جاهزة بعد. يرجى المحاولة بعد لحظات.';

  @override
  String get cameraCaptureFailed =>
      'تعذر التقاط الصورة. يرجى المحاولة مرة أخرى.';

  @override
  String get cameraGalleryFailed =>
      'تعذر فتح معرض الصور. تحقق من الأذونات في الإعدادات.';

  @override
  String get cameraEmptyConverted =>
      'الصورة المحوّلة فارغة. يرجى التقاط أو اختيار صورة أخرى.';

  @override
  String get cameraUnsupportedImage =>
      'تعذرت معالجة هذه الصورة. اختر JPEG أو PNG أو WebP أو التقط مباشرة.';

  @override
  String get cameraFrameHint => 'ضع وجبتك داخل الإطار واضغط للالتقاط';

  @override
  String get cameraAiNote => 'تُرسل الصور إلى الذكاء الاصطناعي لتقدير التغذية';

  @override
  String get cameraGallery => 'المعرض';

  @override
  String get cameraTips => 'نصائح';

  @override
  String get cameraAnalyzing => 'جارٍ التحليل…';

  @override
  String get cameraPreparingImage => 'جارٍ تجهيز الصورة…';

  @override
  String get cameraCalculating => 'جارٍ تقدير السعرات والتغذية…';

  @override
  String get upgradePro => 'الترقية إلى Pro';

  @override
  String get cameraTipsTitle => 'نصائح لأفضل النتائج';

  @override
  String get cameraTip1 => 'صوّر من الأعلى ليظهر الطبق بالكامل';

  @override
  String get cameraTip2 => 'تأكد من إضاءة جيدة وتجنب الإضاءة الخلفية';

  @override
  String get cameraTip3 => 'ضع مرجع حجم للمساعدة في تقدير الحصة';

  @override
  String get cameraTip4 => 'ركّز على طبق رئيسي واحد في كل صورة';

  @override
  String get cameraTip5 =>
      'تجنب التصوير عبر الزجاج أو العبوات التي تخفي الطعام';

  @override
  String get cameraTip6 => 'اقترب أكثر للأطعمة الصغيرة لتمييزها بوضوح';

  @override
  String get analysisBadge => 'نتيجة التحليل';

  @override
  String get editResultTooltip => 'تعديل النتيجة';

  @override
  String get mealSectionLabel => 'الوجبة';

  @override
  String get nutritionInfo => 'حقائق التغذية';

  @override
  String get resultDisclaimer =>
      'قد تختلف التقديرات الغذائية. يمكنك التعديل قبل الحفظ.';

  @override
  String get savedToDiary => 'تم الحفظ في اليوميات';

  @override
  String get savingEllipsis => 'جارٍ الحفظ…';

  @override
  String get saveToDiary => 'حفظ في اليوميات';

  @override
  String mealSavedToast(String name) {
    return 'تم حفظ $name في اليوميات.';
  }

  @override
  String get shareAnalysisFooter => 'تقدير غذائي · YakurtLife';

  @override
  String get sharePrepareFailed => 'تعذر تجهيز صورة المشاركة.';

  @override
  String get feedbackThanks => 'شكرًا لك، تساعد ملاحظاتك في تحسين التقديرات.';

  @override
  String get feedbackQuestion => 'هل كان هذا التقدير دقيقًا؟';

  @override
  String get needsCorrection => 'يحتاج إلى تصحيح';

  @override
  String get whatWasWrong => 'ما الذي لم يكن دقيقًا؟';

  @override
  String get reasonWrongFood => 'طعام خاطئ';

  @override
  String get reasonPortion => 'حجم الحصة';

  @override
  String get reasonNutrition => 'القيم الغذائية';

  @override
  String get feedbackSendFailed => 'تعذر إرسال التقييم.';

  @override
  String get editEstimateTitle => 'تعديل التقدير';

  @override
  String get foodNameLabel => 'اسم الطعام';

  @override
  String get servingLabel => 'حصة';

  @override
  String get editValidationError =>
      'يرجى التحقق من اسم الطعام والحصة والقيم الغذائية.';

  @override
  String get searchFoodOnline => 'ابحث عن الطعام';

  @override
  String get foodsHeading => 'الأطعمة';

  @override
  String get onlineResults => 'نتائج عبر الإنترنت';

  @override
  String get noFoodFound =>
      'لم يتم العثور على طعام. جرّب اسمًا إنجليزيًا أو أضف يدويًا.';

  @override
  String get barcodeLookupTitle => 'البحث بالباركود';

  @override
  String get barcodeInputLabel => 'أدخل رقم الباركود';

  @override
  String get lookupAction => 'بحث';

  @override
  String get barcodeNotFound => 'لم يتم العثور على منتج بهذا الباركود.';

  @override
  String get nutritionPer100g => 'التغذية المقدرة لكل 100 جم';

  @override
  String get servingRangeError => 'أدخل حصة بين 1 و3000 جم.';

  @override
  String get addToDiary => 'إضافة إلى اليوميات';

  @override
  String addedToMealToast(String food, String meal) {
    return 'تمت إضافة $food إلى $meal';
  }

  @override
  String get voiceInputTip =>
      'اضغط على شريط البحث واستخدم ميكروفون لوحة المفاتيح للإملاء.';

  @override
  String get fastingSubtitle => 'تابع نوافذ الأكل والصيام الخاصة بك';

  @override
  String get fastingActiveBadge => 'قيد الصيام';

  @override
  String get fastingPlanBadge => 'خطة اليوم';

  @override
  String get fastedLabel => 'تم صيامها';

  @override
  String get fastingHoursLabel => 'ساعات الصيام';

  @override
  String fastingWindowActive(String start, String end) {
    return 'بدأ $start · النهاية المتوقعة $end';
  }

  @override
  String fastingScheduleInfo(int fast, int eat) {
    return 'جدول $fast:$eat · صيام $fast س، أكل $eat س';
  }

  @override
  String fastingSavedToast(String duration) {
    return 'تم حفظ جلسة الصيام $duration';
  }

  @override
  String get endFasting => 'إنهاء الصيام';

  @override
  String get startFasting => 'بدء الصيام';

  @override
  String get chooseFastingSchedule => 'اختر جدول الصيام';

  @override
  String get fastingExampleHint =>
      'مثلاً 16:8 يعني الصيام 16 ساعة والأكل خلال نافذة 8 ساعات.';

  @override
  String get fastingHistoryEmpty => 'ستظهر الجلسات المكتملة هنا.';

  @override
  String get fastingTipTitle => 'ابدأ برفق';

  @override
  String get fastingTipBody =>
      'اختر نافذة تناسب روتينك اليومي. يمكنك التوقف في أي وقت إذا شعرت بتعب.';

  @override
  String get chooseDate => 'اختر التاريخ';

  @override
  String get activeDaysLabel => 'نشط';

  @override
  String activeDaysCount(int count) {
    return '$count أيام';
  }

  @override
  String get greenDaysLabel => 'أيام الالتزام';

  @override
  String get shareSuccess => 'شارك إنجازك';

  @override
  String get noMealsRecordedDay => 'لا توجد وجبات مسجلة لهذا اليوم.';

  @override
  String get viewDayDetails => 'عرض تفاصيل اليوم';

  @override
  String get noMealsForSlot => 'لم يُسجل طعام لهذه الوجبة بعد.';

  @override
  String get trackNow => 'سجّل الآن';

  @override
  String get addMore => 'أضف المزيد';

  @override
  String get shareToApps => 'مشاركة عبر التطبيقات';

  @override
  String get activityCaloriesBurned => 'السعرات المحروقة من النشاط';

  @override
  String get remainingCalories => 'السعرات المتبقية';

  @override
  String get noNutritionDataDay => 'لا توجد بيانات تغذية لهذا اليوم بعد.';

  @override
  String get noFoodLoggedYet => 'لم يتم تسجيل طعام بعد.';

  @override
  String get editServing => 'تعديل الحصة';

  @override
  String get editServingHint =>
      'عدّل الكمية وستتغير السعرات والعناصر الغذائية معها.';

  @override
  String get approximateWeight => 'الوزن التقريبي';

  @override
  String get amount => 'الكمية';

  @override
  String get unit => 'الوحدة';

  @override
  String get servingSaveFailed => 'تعذر حفظ تغيير الحصة.';

  @override
  String get unitEggs => 'بيض';

  @override
  String get unitPieces => 'قطع';

  @override
  String get unitCup => 'كوب';

  @override
  String get unitTbsp => 'ملاعق كبيرة';

  @override
  String get unitTsp => 'ملاعق صغيرة';

  @override
  String get streakAndDiamonds => 'السلسلة والماس';

  @override
  String get yourNextMilestone => 'إنجازك التالي';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get todaysDiamondChests => 'صناديق الماس اليوم';

  @override
  String get chestsHint =>
      'سجل الإفطار أو الغداء أو العشاء لفتح صندوق. استلمه لحفظ الماسات.';

  @override
  String get chestClaimedToast => 'تمت إضافة ٥ ماسات إلى رصيدك!';

  @override
  String get streakShop => 'متجر السلسلة';

  @override
  String get shieldAddedToast => 'تمت إضافة درع السلسلة إلى مخزونك.';

  @override
  String get shieldLimitToast => 'يمكنك الاحتفاظ بدرعين كحد أقصى.';

  @override
  String get shieldNeedDiamondsToast => 'تحتاج إلى ٦٠ ماسة للحصول على درع.';

  @override
  String get rewardsSyncNote =>
      'تتم مزامنة المكافآت مع حسابك. يحمي الدرع يومًا فائتًا تلقائيًا.';

  @override
  String get chestMorningTitle => 'صندوق نشاط الصباح';

  @override
  String get chestMorningSub => 'سجل الإفطار لفتحه.';

  @override
  String get chestMiddayTitle => 'صندوق توازن منتصف اليوم';

  @override
  String get chestMiddaySub => 'سجل الغداء أو وجبة خفيفة لفتحه.';

  @override
  String get chestEveningTitle => 'صندوق طاقة المساء';

  @override
  String get chestEveningSub => 'سجل العشاء لفتحه.';

  @override
  String get dayStreak => 'أيام متتالية';

  @override
  String get loggedTodayTitle => 'سجلت طعامًا اليوم — واصل!';

  @override
  String get trackFoodStreakTitle => 'سجل طعامًا لتحافظ على سلسلتك!';

  @override
  String get loggedTodaySub => 'عد غدًا لإضافة يوم آخر.';

  @override
  String get trackFoodStreakSub => 'سجل طعامًا كل يوم لتبقى الشعلة متقدة.';

  @override
  String get longestStreak => 'أطول سلسلة';

  @override
  String milestoneDays(int target) {
    return 'إنجاز $target يوم';
  }

  @override
  String reachTargetEarn(int target, int reward) {
    return 'اصل إلى $target يوم لكسب $reward ألماسة';
  }

  @override
  String get claimed5Diamonds => 'تم الاستلام · ٥ ماسات';

  @override
  String get claim5Diamonds => 'استلم ٥ ماسات';

  @override
  String get collected => 'تم الجمع';

  @override
  String get locked => 'مقفل';

  @override
  String get streakShield => 'درع السلسلة';

  @override
  String get streakShieldDesc => 'احمِ سلسلتك عند تفويت يوم واحد.';

  @override
  String get owned => 'المملوك';

  @override
  String get getAction => 'احصل';

  @override
  String get accountAndGoals => 'الحساب والأهداف';

  @override
  String get settings => 'الإعدادات';

  @override
  String get weightProgress => 'تقدم الوزن';

  @override
  String get addFirstWeight => 'أضف وزنك الأول لمتابعة تقدمك';

  @override
  String get entries => 'إدخالات';

  @override
  String get previous => 'السابق';

  @override
  String get weightSavedDevice => 'يُحفظ الوزن على هذا الجهاز.';

  @override
  String get dailyGoal => 'الهدف اليومي';

  @override
  String get nutritionGoals => 'أهداف التغذية';

  @override
  String get overview => 'نظرة عامة';

  @override
  String get aboutYakurtLife => 'حول YakurtLife';

  @override
  String get yourNutritionCompanion => 'رفيقك الغذائي';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get signOutOnDevice => 'تسجيل الخروج من هذا الجهاز';

  @override
  String get updateWeight => 'تحديث الوزن';

  @override
  String get calorieGoal => 'هدف السعرات';

  @override
  String get dailyCalories => 'السعرات اليومية';

  @override
  String get signOutQuestion => 'هل تريد تسجيل الخروج؟';

  @override
  String get signOutReenterHint =>
      'يمكنك تسجيل الدخول مجددًا باستخدام Google في أي وقت.';

  @override
  String get stay => 'البقاء';

  @override
  String get adminCenter => 'مركز الإدارة';

  @override
  String get adminCenterSubtitle => 'إدارة المستخدمين ومراجعة مؤشرات المنتج';

  @override
  String get buddyTitle => 'لننشئ عادات صحية معًا';

  @override
  String get buddySubtitle => 'ادعُ صديقًا لمتابعة أهدافك';

  @override
  String get inviteCopied => 'تم نسخ الدعوة';

  @override
  String get invite => 'دعوة';

  @override
  String get inviteShareMessage => 'تابع تغذيتك معي على YakurtLife!';

  @override
  String get yakurtLifeAccount => 'حساب YakurtLife';

  @override
  String get googleConnected => 'Google متصل';

  @override
  String get energy => 'الطاقة';

  @override
  String get foodsLogged => 'الأطعمة المسجلة';

  @override
  String get kcalToday => 'سعرات اليوم';

  @override
  String get settingsAccount => 'الحساب';

  @override
  String get settingsMyGoals => 'أهدافي';

  @override
  String get settingsDiaryWater => 'اليوميات وتتبع الماء';

  @override
  String get settingsReminders => 'التذكيرات';

  @override
  String get settingsUnits => 'الوحدات';

  @override
  String get settingsFoodCountry => 'بلد قاعدة الوصفات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get themeSystem => 'افتراضي النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get settingsHelpFaq => 'المساعدة والأسئلة الشائعة';

  @override
  String get needHelp => 'هل تحتاج مساعدة؟';

  @override
  String get contactSupport => 'تواصل مع الدعم عبر support@yakurtlife.com.';

  @override
  String get friendlyCompanion => 'رفيقك الودود للتغذية.';

  @override
  String get userId => 'معرّف المستخدم';

  @override
  String get emailAddress => 'البريد الإلكتروني';

  @override
  String get subscription => 'الاشتراك';

  @override
  String get manageProPlan => 'إدارة خطة YakurtLife Pro الخاصة بك';

  @override
  String get resetSubtitle => 'إزالة البيانات المسجلة والبدء من جديد';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get logOutSubtitle => 'تسجيل الخروج من هذا الحساب على هذا الجهاز';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountSubtitle => 'إزالة حسابك وبياناتك نهائيًا';

  @override
  String get resetAccountTitle => 'إعادة تعيين بيانات الحساب؟';

  @override
  String get resetAccountMessage =>
      'سيؤدي هذا إلى حذف ملفك ويومياتك وسجل الوزن والمكافآت، مع بقاء حسابك واشتراكك نشطين.';

  @override
  String get deleteAccountTitle => 'هل تريد حذف حسابك؟';

  @override
  String get deleteAccountMessage =>
      'سيؤدي هذا إلى حذف الحساب وجميع بياناته نهائيًا.';

  @override
  String get uploadProfilePhoto => 'رفع صورة الملف الشخصي';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get city => 'المدينة';

  @override
  String get sex => 'الجنس';

  @override
  String get female => 'أنثى';

  @override
  String get male => 'ذكر';

  @override
  String get preferNotToSay => 'أفضّل عدم التحديد';

  @override
  String get dietaryPreference => 'التفضيل الغذائي';

  @override
  String get noPreference => 'بلا تفضيل';

  @override
  String get vegetarian => 'نباتي';

  @override
  String get vegan => 'نباتي صرف';

  @override
  String get glutenFree => 'خالٍ من الغلوتين';

  @override
  String get dairyFree => 'خالٍ من الألبان';

  @override
  String get dateOfBirth => 'تاريخ الميلاد';

  @override
  String get notSet => 'غير محدد';

  @override
  String get height => 'الطول';

  @override
  String get loseWeight => 'إنقاص الوزن';

  @override
  String get eatHealthier => 'تناول طعام صحي أكثر';

  @override
  String get gainWeight => 'زيادة الوزن';

  @override
  String get buildMuscle => 'بناء العضلات';

  @override
  String get startingWeight => 'الوزن الابتدائي';

  @override
  String get goalWeight => 'الوزن المستهدف';

  @override
  String get activityLevel => 'مستوى النشاط';

  @override
  String get sedentary => 'خامل';

  @override
  String get light => 'خفيف';

  @override
  String get moderate => 'متوسط';

  @override
  String get active => 'نشط';

  @override
  String get veryActive => 'نشط جدًا';

  @override
  String get weeklyGoal => 'الهدف الأسبوعي';

  @override
  String get slowAndSteady => 'بطيء وثابت';

  @override
  String get balanced => 'متوازن';

  @override
  String get ambitious => 'طموح';

  @override
  String get stepsLabel => 'الخطوات';

  @override
  String get dailyCalorieGoal => 'هدف السعرات اليومي';

  @override
  String get waterGoal => 'هدف الماء';

  @override
  String get waterGoalSub => 'تغيير هدف الترطيب اليومي';

  @override
  String get diarySub => 'سجل الوجبات وإجمالي التغذية اليومي';

  @override
  String get waterGoalMl => 'هدف الماء (مل)';

  @override
  String get waterGoalOz => 'هدف الماء (أونصة)';

  @override
  String get remindersEnabled => 'تفعيل التذكيرات';

  @override
  String get remindersMealsHint => 'اختر الوجبات التي تريد التذكير بها';

  @override
  String get reminderSchedule => 'جدول التذكيرات';

  @override
  String get reminderNotEnabled =>
      'جدولة الإشعارات غير مفعّلة بعد في هذا الإصدار.';

  @override
  String get unitsMetric => 'متري · كجم، سم، مل';

  @override
  String get unitsImperial => 'إمبراطوري · رطل، بوصة، أونصة';

  @override
  String get chooseRecipeCountry =>
      'اختر بلد قاعدة الوصفات المستخدمة في الاستكشاف.';

  @override
  String get completeProfileFirst => 'أكمل ملفك الشخصي أولاً.';

  @override
  String get profileSaved => 'تم حفظ الملف الشخصي.';

  @override
  String get welcomeToRecipes => 'مرحبًا بك في الوصفات!';

  @override
  String get recipesIntro1 => 'حوّل تجربة الطهي إلى رحلة ممتعة ومفيدة.';

  @override
  String get recipesIntro2 =>
      'لنبدأ ببعض الأسئلة عن عاداتك وتفضيلاتك في الطهي.';

  @override
  String get showMeRecipes => 'اعرض الوصفات';

  @override
  String get cookingLevelQuestion => 'ما مستوى خبرتك في الطهي؟';

  @override
  String get cookingTimeQuestion => 'كم من الوقت لديك؟';

  @override
  String get foodPrefQuestion => 'ما نوع الطعام الذي تفضله؟';

  @override
  String get canChangePrefsAnytime => 'يمكنك تغيير هذه التفضيلات في أي وقت.';

  @override
  String get wizardBeginner => 'مبتدئ';

  @override
  String get wizardBeginnerSub => 'أتعلم الأساسيات';

  @override
  String get wizardHomeCook => 'طاهٍ منزلي';

  @override
  String get wizardHomeCookSub => 'أطبخ أطباقًا مألوفة';

  @override
  String get wizardConfident => 'متمكن';

  @override
  String get wizardConfidentSub => 'أحب تجربة تقنيات جديدة';

  @override
  String get wizardUnder20 => 'أقل من 20 دقيقة';

  @override
  String get wizardUnder20Sub => 'وصفات سريعة';

  @override
  String get wizardUnder45 => 'أقل من 45 دقيقة';

  @override
  String get wizardUnder45Sub => 'وقت أطول قليلًا';

  @override
  String get wizardAnyTime => 'أي مدة';

  @override
  String get wizardAnyTimeSub => 'لا يوجد حد زمني';

  @override
  String get wizardShowAllSub => 'اعرض كل الوصفات';

  @override
  String get wizardPlantForwardSub => 'أفكار تعتمد على النباتات';

  @override
  String get wizardPlantBasedSub => 'وصفات نباتية';

  @override
  String get filterRecipes => 'تصفية الوصفات';

  @override
  String get filterMetadataNote =>
      'تطابق عوامل التصفية عناوين الوصفات والفئات والمكونات المتاحة.';

  @override
  String seeRecipesCount(int count) {
    return 'عرض $count وصفة';
  }

  @override
  String get groceryList => 'قائمة التسوق';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get emptyGroceryHint => 'أضف مكونات من وصفة لتظهر هنا.';

  @override
  String itemsCheckedCount(int checked, int total) {
    return 'تم تحديد $checked من $total';
  }

  @override
  String get removeItem => 'إزالة العنصر';

  @override
  String get finishShopping => 'إنهاء التسوق · إزالة المحدد';

  @override
  String get searchRecipesHint => 'ابحث عن وصفات من العالم';

  @override
  String get findRecipesFromPhoto => 'ابحث عن وصفات من صورة المكونات';

  @override
  String get discover => 'اكتشف';

  @override
  String get myFavorites => 'مفضلاتي';

  @override
  String get popularCategories => 'فئات شائعة';

  @override
  String get exploreByCountry => 'استكشف حسب البلد';

  @override
  String recipeDatabaseLabel(String country) {
    return 'قاعدة الوصفات: $country';
  }

  @override
  String recipesFromCountry(String country) {
    return 'وصفات من $country';
  }

  @override
  String get searchResults => 'نتائج البحث';

  @override
  String get noFavoriteRecipes => 'لا توجد وصفات مفضلة بعد.';

  @override
  String get noRecipesFound => 'لم يتم العثور على وصفات.';

  @override
  String get themealdbFooter =>
      'بيانات TheMealDB · قد لا تتوفر القيم الغذائية لكل وصفة.';

  @override
  String get recipeCatalogError =>
      'تعذر الوصول إلى قائمة الوصفات. تحقق من اتصال الإنترنت.';

  @override
  String get recipeLoadError => 'تعذر تحميل هذه الوصفات. حاول مرة أخرى.';

  @override
  String get recipeCategoryError => 'تعذر تحميل هذه الفئة. حاول مرة أخرى.';

  @override
  String get recipeSearchError => 'البحث عبر الإنترنت غير متاح مؤقتًا.';

  @override
  String get recipeDetailsUnavailable => 'تفاصيل الوصفة غير متاحة.';

  @override
  String get translatingRecipe => 'جارٍ ترجمة الوصفة…';

  @override
  String get translationUnavailable =>
      'الترجمة غير متاحة؛ يتم عرض النص الأصلي.';

  @override
  String get ingredients => 'المكونات';

  @override
  String get cookingSteps => 'خطوات الطهي';

  @override
  String get sourceLabel => 'المصدر';

  @override
  String get addIngredientsToBasket => 'أضف المكونات إلى السلة';

  @override
  String get addIngredientsToGrocery => 'إضافة المكونات إلى قائمة التسوق';

  @override
  String get ingredientsAddedToast => 'تمت إضافة المكونات إلى قائمة التسوق.';

  @override
  String get recipeDetailsAction => 'تفاصيل الوصفة';

  @override
  String get addFavoriteTooltip => 'إضافة إلى المفضلة';

  @override
  String get removeFavoriteTooltip => 'إزالة من المفضلة';

  @override
  String get themealdbDetailNote =>
      'تعليمات TheMealDB. قد لا تتوفر معلومات التغذية.';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseFromGallery => 'اختر من المعرض';

  @override
  String get recipesFromIngredients => 'وصفات من مكوناتك';

  @override
  String get iCanSee => 'المكونات المرئية';

  @override
  String get aiRecipeDisclaimer =>
      'القيم الغذائية تقدير بالذكاء الاصطناعي. راجع المكونات والخطوات قبل الطهي.';

  @override
  String get filterGroupPrep => 'طريقة التحضير';

  @override
  String get filterGroupDiets => 'الأنظمة الغذائية';

  @override
  String get filterGroupOther => 'أخرى';

  @override
  String get catChicken => 'دجاج';

  @override
  String get catSeafood => 'مأكولات بحرية';

  @override
  String get catSnack => 'وجبة خفيفة';

  @override
  String get catDessert => 'تحلية';

  @override
  String get catSalad => 'سلطة';

  @override
  String get catShake => 'مخفوق';

  @override
  String get catSoup => 'حساء';

  @override
  String get catSmoothie => 'سموذي';

  @override
  String get prepQuick => 'سريع التحضير';

  @override
  String get prepOnTheGo => 'سريع للتنقل';

  @override
  String get prepFewIngredients => 'مكونات قليلة';

  @override
  String get prepBaking => 'خبز في الفرن';

  @override
  String get prepCasserole => 'طاجن';

  @override
  String get prepEasy => 'سهل';

  @override
  String get prepBasic => 'أساسي';

  @override
  String get dietLowCarb => 'منخفض الكربوهيدرات';

  @override
  String get dietLowFat => 'منخفض الدهون';

  @override
  String get dietHighProtein => 'عالي البروتين';

  @override
  String get dietHighFiber => 'غني بالألياف';

  @override
  String get dietCleanEating => 'أكل صحي نظيف';

  @override
  String get dietKetogenic => 'كيتو';

  @override
  String get dietPescatarian => 'نباتي مع أسماك';

  @override
  String get dietSugarFree => 'خالٍ من السكر';

  @override
  String get dietLactoseFree => 'خالٍ من اللاكتوز';

  @override
  String get dietGlutenFree => 'خالٍ من الغلوتين';

  @override
  String get dietDetox => 'ديتوكس';

  @override
  String get ingVegetables => 'خضروات';

  @override
  String get ingFruits => 'فواكه';

  @override
  String get ingMeat => 'لحم';

  @override
  String get ingFish => 'سمك';

  @override
  String get ingSweet => 'حلو';

  @override
  String get otherChristmas => 'عيد الميلاد';

  @override
  String get countryAmerican => 'أمريكي';

  @override
  String get countryBritish => 'بريطاني';

  @override
  String get countryCanadian => 'كندي';

  @override
  String get countryChinese => 'صيني';

  @override
  String get countryCroatian => 'كرواتي';

  @override
  String get countryDutch => 'هولندي';

  @override
  String get countryEgyptian => 'مصري';

  @override
  String get countryFilipino => 'فلبيني';

  @override
  String get countryFrench => 'فرنسي';

  @override
  String get countryGreek => 'يوناني';

  @override
  String get countryIndian => 'هندي';

  @override
  String get countryIrish => 'أيرلندي';

  @override
  String get countryItalian => 'إيطالي';

  @override
  String get countryJamaican => 'جامايكي';

  @override
  String get countryJapanese => 'ياباني';

  @override
  String get countryKenyan => 'كيني';

  @override
  String get countryMalaysian => 'ماليزي';

  @override
  String get countryMexican => 'مكسيكي';

  @override
  String get countryMoroccan => 'مغربي';

  @override
  String get countryPolish => 'بولندي';

  @override
  String get countryPortuguese => 'برتغالي';

  @override
  String get countryRussian => 'روسي';

  @override
  String get countrySpanish => 'إسباني';

  @override
  String get countryThai => 'تايلندي';

  @override
  String get countryTunisian => 'تونسي';

  @override
  String get countryTurkish => 'تركي';

  @override
  String get countryUkrainian => 'أوكراني';

  @override
  String get countryVietnamese => 'فيتنامي';

  @override
  String get yakurtLifePro => 'YakurtLife Pro';

  @override
  String get proHeroTitle => 'مزيد من الدعم لأهدافك';

  @override
  String get proHeroSubtitle => 'تتبع بسيط للتغذية ومساحة أكبر للتقدم.';

  @override
  String get monthlyPlan => 'الخطة الشهرية';

  @override
  String get cancelAnytime => 'يمكن الإلغاء في أي وقت';

  @override
  String get perMonth => '/ شهر';

  @override
  String get targetPriceNote =>
      'السعر المستهدف. سيعرض Google Play سعرك المحلي بعد إعداد الفوترة.';

  @override
  String get proFeatureScansTitle =>
      '٣٠ تحليلًا للطعام بالذكاء الاصطناعي يوميًا';

  @override
  String proFeatureScansSub(int count) {
    return 'تتضمن الخطة المجانية $count عمليات مسح يوميًا.';
  }

  @override
  String get proFeatureRecipesTitle => 'وصفات بلغتك';

  @override
  String get proFeatureRecipesSub =>
      'اجمع الترجمات وإرشادات التغذية في مكان واحد.';

  @override
  String get proFeatureRestoreTitle => 'استعد الاشتراك على أجهزتك الأخرى';

  @override
  String get proFeatureRestoreSub => 'يرتبط Pro بحساب YakurtLife الخاص بك.';

  @override
  String get proIsActive => 'Pro نشط';

  @override
  String get subscriptionVerified => 'تم التحقق من الاشتراك';

  @override
  String proAccessThrough(String date) {
    return 'الصلاحية حتى $date';
  }

  @override
  String get playBillingUnavailable =>
      'فواتير Google Play غير متاحة على هذا الجهاز.';

  @override
  String get playSubUnavailable =>
      'الاشتراك غير متاح بعد. أنشئه في Play Console وثبّت التطبيق من مسار اختبار Play.';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get playBillingFooter =>
      'يتم الفوترة شهريًا عبر Google Play بالسعر المعروض عند الدفع. يمكنك الإدارة أو الإلغاء من Google Play.';

  @override
  String get playCouldNotStart => 'تعذر على Google Play بدء عملية الشراء.';

  @override
  String get playPending => 'عملية الشراء معلقة في Google Play.';

  @override
  String get proActivated => 'تم تفعيل YakurtLife Pro.';

  @override
  String get purchaseFailed => 'فشلت عملية الشراء.';

  @override
  String get adminUnavailable => 'صلاحية الإدارة غير متاحة لهذا الحساب.';

  @override
  String get adminNoPermissions => 'لم يتم تعيين صلاحيات إدارة.';

  @override
  String get adminAiFeedback => 'تقييمات الذكاء الاصطناعي';

  @override
  String get adminUsers => 'المستخدمون';

  @override
  String get adminAudit => 'سجل التدقيق';

  @override
  String get adminLast30Days => 'آخر 30 يومًا';

  @override
  String get adminTotalUsers => 'إجمالي المستخدمين';

  @override
  String get adminNewUsers => 'مستخدمون جدد';

  @override
  String get adminAiScans => 'عمليات مسح AI';

  @override
  String get adminScansToday => 'مسح اليوم';

  @override
  String get adminFeedbackResponses => 'ردود التقييم';

  @override
  String get adminAccuracyFeedback => 'دقة التقييمات';

  @override
  String get adminProSubscribers => 'مشتركو Pro';

  @override
  String get adminProConversion => 'معدل التحويل إلى Pro';

  @override
  String get adminAggregatedNote =>
      'المقاييس مجمّعة ولا تُعرض السجلات الشخصية هنا.';

  @override
  String get adminResponses => 'الردود';

  @override
  String get adminMarkedAccurate => 'مُصنَّف كدقيق';

  @override
  String get adminReportedIssue => 'المشكلة المبلغ عنها';

  @override
  String get adminNoIssues => 'لا توجد بلاغات خلال هذه الفترة.';

  @override
  String get adminAggregateFeedbackNote =>
      'تُعرض التقييمات المجمّعة فقط دون كشف بيانات شخصية.';

  @override
  String get adminDisableAccount => 'تعطيل الحساب';

  @override
  String get adminEnableAccount => 'تفعيل الحساب';

  @override
  String get adminSearchHint => 'ابحث بالاسم أو البريد';

  @override
  String get adminLoadError => 'تعذر تحميل عرض الإدارة هذا.';

  @override
  String get shareFreshStart => 'بداية جديدة، وجبة تلو الأخرى.';

  @override
  String get shareTrackedWith => 'تم التتبع عبر YakurtLife';

  @override
  String get shareCelebrateHeading => 'يوم يستحق الاحتفال';

  @override
  String shareSuccessSub(String date, int activeDays) {
    return '$date · $activeDays يومًا نشطًا';
  }

  @override
  String shareSuccessFooter(int meals, int greenDays, String weightChange) {
    return '$meals وجبات · $greenDays أيام هدف · $weightChange كجم · YakurtLife';
  }

  @override
  String get shareMyProgress => 'تقدمي في YakurtLife';

  @override
  String get shareDefaultQuote => 'يبدأ اليوم اللذيذ بخيارات صغيرة';

  @override
  String shareKcalGoal(int goal) {
    return 'سعرة / هدف $goal سعرة';
  }

  @override
  String shareAboveGoal(int diff) {
    return 'أعلى بـ $diff سعرة';
  }

  @override
  String shareToGoal(int diff) {
    return 'متبقي $diff سعرة للهدف';
  }

  @override
  String get shareTodaysPlate => 'طبق اليوم';

  @override
  String get syncPendingBadge => 'بانتظار المزامنة';

  @override
  String get syncFailedBadge => 'فشلت المزامنة';

  @override
  String syncBannerPending(int count) {
    return '$count تغييرات بانتظار المزامنة';
  }

  @override
  String get syncBannerSyncing => 'جارٍ مزامنة التغييرات...';

  @override
  String syncBannerFailed(int count) {
    return 'فشلت مزامنة $count عناصر';
  }

  @override
  String get syncBannerPausedAuth => 'سجّل الدخول مجددًا لاستئناف المزامنة';

  @override
  String get syncNowAction => 'مزامنة الآن';

  @override
  String get syncReviewAction => 'مراجعة';

  @override
  String get syncFailedSheetTitle => 'العناصر التي فشلت مزامنتها';

  @override
  String get syncDiscardAction => 'تجاهل';

  @override
  String get syncFailedItemHint =>
      'رفض الخادم هذا العنصر. يمكنك إعادة المحاولة أو تجاهله.';

  @override
  String get barcodeScannerTitle => 'مسح الباركود';

  @override
  String get barcodeScannerHint => 'وجّه الكاميرا نحو باركود المنتج الغذائي';

  @override
  String get barcodeEnterManually => 'إدخال الرمز يدوياً';

  @override
  String get barcodeToggleFlash => 'تبديل الفلاش';

  @override
  String get barcodeCameraDenied =>
      'يلزم إذن الكاميرا لمسح الباركود. لا يزال بإمكانك إدخال الرمز يدوياً.';

  @override
  String get barcodeCameraPermanentlyDenied =>
      'تم رفض إذن الكاميرا نهائياً. افتح الإعدادات لتفعيله أو أدخل الباركود يدوياً.';

  @override
  String get openSettingsAction => 'فتح الإعدادات';

  @override
  String get barcodeMissingNutrition =>
      'تم العثور على المنتج لكن بياناته الغذائية غير مكتملة على OpenFoodFacts. يمكنك إدخال القيم يدوياً.';

  @override
  String barcodeNotFoundManualHint(String code) {
    return 'لم يتم العثور على منتج للرمز $code. يمكنك إدخال هذا الطعام يدوياً.';
  }

  @override
  String get enterFoodManually => 'إدخال الطعام يدوياً';

  @override
  String get manualFoodTitle => 'إضافة طعام يدوياً';

  @override
  String nutritionPerServing(String serving) {
    return 'لكل حصة ($serving)';
  }

  @override
  String get nutritionUnitPer100g => 'لكل 100 غ';

  @override
  String get nutritionUnitPerServing => 'لكل حصة';

  @override
  String get servingsCountLabel => 'عدد الحصص';

  @override
  String get nutritionMissingValue => 'غير متوفر';

  @override
  String get reminderPermissionDenied =>
      'إذن الإشعارات متوقف. اسمح بالإشعارات لتلقي تذكيرات الوجبات اليومية.';

  @override
  String get reminderPermissionPermanentlyDenied =>
      'الإشعارات محظورة في إعدادات النظام. افتح الإعدادات للسماح بالتذكيرات.';

  @override
  String get reminderActiveSummary =>
      'تمت جدولة تذكيرات الوجبات اليومية (وقت تسليم تقريبي).';

  @override
  String get reminderChannelName => 'تذكيرات الوجبات';

  @override
  String get reminderChannelDesc => 'تذكيرات يومية لتسجيل وجباتك في YakurtLife';

  @override
  String get reminderBreakfastTitle => 'حان وقت الإفطار';

  @override
  String get reminderBreakfastBody =>
      'سجّل إفطارك في YakurtLife للحفاظ على أهدافك الغذائية.';

  @override
  String get reminderLunchTitle => 'حان وقت الغداء';

  @override
  String get reminderLunchBody => 'لا تنسَ تسجيل غدائك في YakurtLife.';

  @override
  String get reminderDinnerTitle => 'حان وقت العشاء';

  @override
  String get reminderDinnerBody =>
      'سجّل عشاءك في YakurtLife لإكمال يومياتك اليوم.';

  @override
  String reminderTimeLabel(String time) {
    return 'يومياً الساعة $time';
  }

  @override
  String get voiceListening => 'جاري الاستماع… انطق اسم الطعام';

  @override
  String get voiceStopAction => 'إيقاف';

  @override
  String get voiceUnavailable => 'البحث الصوتي غير متوفر لهذه اللغة على جهازك.';

  @override
  String get voiceMicDenied => 'يلزم إذن الميكروفون للبحث الصوتي.';

  @override
  String get voiceMicPermanentlyDenied =>
      'تم رفض إذن الميكروفون نهائياً. افتح الإعدادات لتفعيل البحث الصوتي.';

  @override
  String get voiceTimeout =>
      'لم يتم التقاط أي صوت. حاول التحدث بالقرب من الميكروفون.';

  @override
  String get voiceError =>
      'توقف البحث الصوتي بشكل غير متوقع. يرجى المحاولة مرة أخرى.';

  @override
  String get chartsProgressTitle => 'رسوم التقدم';

  @override
  String get chartRange7Days => '7 أيام';

  @override
  String get chartRange30Days => '30 يوماً';

  @override
  String get chartWeightTrendTitle => 'اتجاه الوزن';

  @override
  String get chartWeightEmptyTitle => 'لا توجد قياسات وزن مؤرخة كافية';

  @override
  String get chartWeightEmptyBody =>
      'سجّل قياسين مؤرخين على الأقل لعرض المنحنى. يتم استبعاد السجلات القديمة دون تاريخ.';

  @override
  String chartWeightSemantics(int count, String latest) {
    return 'مخطط اتجاه الوزن يضم $count قياسات مؤرخة، الأحدث $latest كغ.';
  }

  @override
  String get chartCaloriesTitle => 'السعرات والماكروز';

  @override
  String chartGoalLineLabel(String kcal) {
    return 'الهدف: $kcal سعرة';
  }

  @override
  String get chartCaloriesEmptyTitle => 'لا توجد بيانات غذائية في هذه الفترة';

  @override
  String get chartCaloriesEmptyBody =>
      'سجّل وجباتك لعرض السعرات اليومية وتوزيع الماكروز هنا.';

  @override
  String chartCaloriesSemantics(int days, String avg, String goal) {
    return 'مخطط السعرات لآخر $days يوماً. المتوسط $avg سعرة لليوم المسجل مقابل هدف $goal سعرة.';
  }

  @override
  String get chartMacrosBreakdown => 'متوسط الماكروز (الأيام المسجلة)';

  @override
  String chartTargetWeightLabel(String weight) {
    return 'الهدف: $weight كغ';
  }

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingSexAgeTitle => 'الجنس والعمر';

  @override
  String get onboardingSexAgeSubtitle =>
      'يُستخدم فقط لحساب هدف سعرات يومي آمن.';

  @override
  String get onboardingHeightWeightTitle => 'الطول والوزن الحالي';

  @override
  String get onboardingHeightWeightSubtitle =>
      'يُستخدم لتقدير احتياجك اليومي من الطاقة. يمكنك تعديله في الإعدادات لاحقًا.';

  @override
  String get onboardingPaceSectionTitle => 'الوتيرة الأسبوعية';

  @override
  String get onboardingNameSkipHint =>
      'اختياري — يمكنك التخطي أو التعديل لاحقًا في الإعدادات.';

  @override
  String get tryWithoutSignIn => 'التجربة بدون تسجيل الدخول';

  @override
  String get guestModeBadge => 'وضع الضيف';

  @override
  String get guestDefaultName => 'ضيف';

  @override
  String get guestLocalOnlyTitle => 'محفوظ على هذا الجهاز فقط';

  @override
  String get guestLocalOnlyNotice =>
      'تُحفظ بيانات الضيف على هذا الجهاز فقط وستُفقد عند إزالة التطبيق. سجّل الدخول بحساب Google في أي وقت للنسخ الاحتياطي.';

  @override
  String get guestBannerCompact => 'وضع الضيف · محفوظ على هذا الجهاز فقط';

  @override
  String get guestSignInToBackup => 'سجّل الدخول للنسخ الاحتياطي';

  @override
  String get guestSignInAction => 'تسجيل الدخول عبر Google';

  @override
  String guestFeatureRequiresAccountTitle(String feature) {
    return 'سجّل الدخول لاستخدام $feature';
  }

  @override
  String get guestFeatureRequiresAccountBody =>
      'تتطلب هذه الميزة حساب YakurtLife. سجّل الدخول عبر Google لفتحها ونسخ سجلك المحلي احتياطيًا.';

  @override
  String get guestFeatureAiScan => 'مسح الطعام بالذكاء الاصطناعي';

  @override
  String get guestFeatureRewards => 'السلسلة والمكافآت';

  @override
  String get guestFeaturePro => 'YakurtLife Pro';

  @override
  String get guestFeatureRecipePhoto => 'وصفات بالذكاء الاصطناعي من صورة';

  @override
  String get guestMergedServerProfileKept =>
      'تم تسجيل الدخول! تم الاحتفاظ بملف حسابك الحالي بدلًا من ملف الضيف. يمكنك تعديله من الإعدادات.';

  @override
  String get guestMergedSuccess =>
      'تم تسجيل الدخول! تم ربط بيانات الضيف بحسابك وإضافتها لقائمة المزامنة.';

  @override
  String get guestMergeFailed =>
      'تعذر نقل بيانات الضيف الآن. بياناتك المحلية لا تزال آمنة على هذا الجهاز.';

  @override
  String get guestOpenProfileSettings => 'فتح الإعدادات';

  @override
  String get guestClearDataTitle => 'مسح بيانات الضيف';

  @override
  String get guestClearDataSubtitle =>
      'حذف جميع بيانات الضيف المحلية من هذا الجهاز';

  @override
  String get guestClearDataMessage =>
      'سيتم حذف جميع الوجبات والأوزان والماء والأنشطة المحفوظة في وضع الضيف على هذا الجهاز نهائيًا.';
}
