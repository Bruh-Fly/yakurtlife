// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'YakurtLife';

  @override
  String get navDiary => '日记';

  @override
  String get navRecipes => '食谱';

  @override
  String get navProfile => '个人资料';

  @override
  String get navPro => '专业版';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get summary => '总结';

  @override
  String get details => '详情';

  @override
  String get eaten => '已摄入';

  @override
  String get remaining => '剩余';

  @override
  String get burned => '已消耗';

  @override
  String get nutrition => '营养';

  @override
  String get more => '更多';

  @override
  String get breakfast => '早餐';

  @override
  String get lunch => '午餐';

  @override
  String get dinner => '晚餐';

  @override
  String get snacks => '零食';

  @override
  String get calories => '卡路里';

  @override
  String get protein => '蛋白质';

  @override
  String get carbs => '碳水';

  @override
  String get carbohydrates => '碳水化合物';

  @override
  String get fat => '脂肪';

  @override
  String get totalFat => '总脂肪';

  @override
  String get kcal => '千卡';

  @override
  String get kcalPerDay => '千卡 / 天';

  @override
  String get goal => '目标';

  @override
  String get meals => '餐食';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get saveChanges => '保存更改';

  @override
  String get confirm => '确认';

  @override
  String get close => '关闭';

  @override
  String get retry => '重试';

  @override
  String get edit => '编辑';

  @override
  String get delete => '删除';

  @override
  String get add => '添加';

  @override
  String get apply => '应用';

  @override
  String get done => '完成';

  @override
  String doneCount(int count) {
    return '完成 · 已添加 $count 项';
  }

  @override
  String get back => '返回';

  @override
  String get continueBtn => '继续';

  @override
  String get getStarted => '开始';

  @override
  String get reset => '重置';

  @override
  String get update => '更新';

  @override
  String get search => '搜索';

  @override
  String get camera => '相机';

  @override
  String get barcode => '条形码';

  @override
  String get voiceText => '语音/文字';

  @override
  String get share => '分享';

  @override
  String get preparingShare => '正在生成分享图片…';

  @override
  String get errorTitle => '错误';

  @override
  String get loadingEllipsis => '加载中…';

  @override
  String get notSignedIn => '未登录';

  @override
  String get yes => '是';

  @override
  String get other => '其他';

  @override
  String get stepsUnit => '步';

  @override
  String get daysUnit => '天';

  @override
  String get minUnit => '分钟';

  @override
  String get cupsUnit => '杯';

  @override
  String get activeStatus => '活跃';

  @override
  String get disabledStatus => '已禁用';

  @override
  String get errorDefault => '连接出现问题，请稍后重试。';

  @override
  String get errorTimeout => '服务器响应超时，请稍后重试。';

  @override
  String get errorNetwork => '无法连接到服务器，请检查网络连接后重试。';

  @override
  String get errorUnauthorized => '您的登录会话已过期，请重新登录。';

  @override
  String get errorRateLimited => '您今天的食物分析次数已用完，午夜将刷新。';

  @override
  String get errorImageTooLarge => '图片大小不能超过 150 KB。';

  @override
  String get errorProfileUnavailable => '个人资料不可用。';

  @override
  String get signInFailed => '登录失败，请重试。';

  @override
  String get noSavedProfileFound => '未找到该账号保存的个人资料，请检查 Google 账号或网络连接后重试。';

  @override
  String get welcomeHeadline => '均衡饮食，\n贴合您的目标。';

  @override
  String get welcomeSubtitle => '每天记录饮食并追踪营养。';

  @override
  String get welcomeBenefitPhoto => '通过照片分析餐食';

  @override
  String get welcomeBenefitMacros => '追踪热量与宏量营养素';

  @override
  String get welcomeBenefitGoals => '为您量身定制目标';

  @override
  String get welcomeHaveAccount => '我已有账号';

  @override
  String onboardingStepOf(int step, int total) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get onboardingPrivacyHint => '这些信息仅用于个性化您的目标。';

  @override
  String get onboardingEyebrowGoal => '目标';

  @override
  String get onboardingEyebrowRate => '节奏';

  @override
  String get onboardingEyebrowBody => '身体信息';

  @override
  String get onboardingEyebrowTarget => '您的目标';

  @override
  String get onboardingEyebrowActivity => '活动';

  @override
  String get onboardingEyebrowDiet => '饮食习惯';

  @override
  String get onboardingEyebrowMeals => '用餐安排';

  @override
  String get onboardingEyebrowRecovery => '恢复';

  @override
  String get onboardingEyebrowPersonal => '个性化';

  @override
  String get onboardingGoalTitle => '您希望达成什么目标？';

  @override
  String get onboardingGoalSubtitle => '我们将根据您的目标为您定制计划。';

  @override
  String get onboardingRateTitle => '您希望以什么速度推进？';

  @override
  String get onboardingRateSubtitle => '该估算仅为起点，您随时可以调整。';

  @override
  String get onboardingSexTitle => '您的生理性别是？';

  @override
  String get onboardingSexSubtitle => '这有助于更准确地估算您的每日能量需求。';

  @override
  String get onboardingNameTitle => '我们该如何称呼您？';

  @override
  String get onboardingNameSubtitle => '您的名字将显示在问候语和计划中。';

  @override
  String get onboardingNameLabel => '您的名字';

  @override
  String get onboardingNameHint => '输入名字';

  @override
  String get onboardingWelcomeGreeting => '欢迎，';

  @override
  String get onboardingWelcomePlain => '欢迎';

  @override
  String get onboardingWelcomeMessage => '让我们补充几项信息，为您生成专属计划。';

  @override
  String get onboardingAgeTitle => '您多大了？';

  @override
  String get onboardingAgeSubtitle => '年龄会影响身体的能量消耗。';

  @override
  String get onboardingAgeUnit => '岁';

  @override
  String get onboardingHeightTitle => '您的身高是？';

  @override
  String get onboardingHeightSubtitle => '滑动选择最接近的数值。';

  @override
  String get onboardingWeightTitle => '您目前的体重是？';

  @override
  String get onboardingWeightSubtitle => '作为追踪进度的初始参考。';

  @override
  String get onboardingTargetWeightTitle => '您的目标体重是？';

  @override
  String get onboardingTargetWeightSubtitle => '您可以随时更改目标。';

  @override
  String get onboardingActivityTitle => '您的日常活动水平如何？';

  @override
  String get onboardingActivitySubtitle => '选择最贴近您日常作息的选项。';

  @override
  String get onboardingDietTitle => '您有特殊饮食偏好吗？';

  @override
  String get onboardingDietSubtitle => '选择最适合您的选项。';

  @override
  String get onboardingMealsTitle => '您通常每天吃几餐？';

  @override
  String get onboardingMealsSubtitle => '计划将按此餐数分配每日热量。';

  @override
  String get onboardingExerciseTitle => '您多久锻炼一次？';

  @override
  String get onboardingExerciseSubtitle => '每周平均锻炼次数。';

  @override
  String get onboardingSleepTitle => '您通常睡多久？';

  @override
  String get onboardingSleepSubtitle => '充足睡眠有助于身体恢复。';

  @override
  String get optGoalLoseDetail => '以可持续的节奏减脂';

  @override
  String get optGoalMaintain => '保持体重';

  @override
  String get optGoalMaintainDetail => '每天均衡饮食';

  @override
  String get optGoalGainDetail => '健康增重与增肌';

  @override
  String get optRateSlow => '缓慢';

  @override
  String get optRateSlowDetail => '小幅调整，容易坚持';

  @override
  String get optRateModerate => '稳健';

  @override
  String get optRateModerateDetail => '兼顾进度与生活习惯';

  @override
  String get optRateFast => '更快';

  @override
  String get optRateFastDetail => '每日调整幅度更大';

  @override
  String get optSexFemaleDetail => '使用女性生理代谢公式';

  @override
  String get optSexMaleDetail => '使用男性生理代谢公式';

  @override
  String get optActSedentaryDetail => '久坐为主，很少锻炼';

  @override
  String get optActLightDetail => '每周锻炼 1–3 天';

  @override
  String get optActModerateDetail => '每周锻炼 3–5 天';

  @override
  String get optActActiveDetail => '每周高强度锻炼 6–7 天';

  @override
  String get optActVeryActiveDetail => '体力工作且频繁训练';

  @override
  String get optDietNoneDetail => '饮食多样化';

  @override
  String get optDietVegetarianDetail => '不吃肉';

  @override
  String get optDietVeganDetail => '不吃动物性食品';

  @override
  String get optDietGlutenFreeDetail => '限制小麦和麸质';

  @override
  String get optDietDairyFreeDetail => '避免奶及乳制品';

  @override
  String get optMeals2 => '2 餐';

  @override
  String get optMeals2Detail => '每餐分量较大';

  @override
  String get optMeals3 => '3 餐';

  @override
  String get optMeals3Detail => '早、午、晚餐';

  @override
  String get optMeals4 => '4 餐';

  @override
  String get optMeals4Detail => '全天均匀分配';

  @override
  String get optMeals5 => '5 餐及以上';

  @override
  String get optMeals5Detail => '少食多餐';

  @override
  String get optExNever => '很少';

  @override
  String get optExNeverDetail => '暂无固定锻炼习惯';

  @override
  String get optEx12 => '1–2 次';

  @override
  String get optEx12Detail => '偶尔运动';

  @override
  String get optEx34 => '3–4 次';

  @override
  String get optEx34Detail => '规律锻炼';

  @override
  String get optEx5Plus => '5 次及以上';

  @override
  String get optEx5PlusDetail => '高频训练';

  @override
  String get optSleepLess6 => '少于 6 小时';

  @override
  String get optSleepLess6Detail => '经常晚睡或睡眠不足';

  @override
  String get optSleep67 => '6–7 小时';

  @override
  String get optSleep67Detail => '中等睡眠时长';

  @override
  String get optSleep78 => '7–8 小时';

  @override
  String get optSleep78Detail => '常见睡眠时长';

  @override
  String get optSleep8Plus => '超过 8 小时';

  @override
  String get optSleep8PlusDetail => '更长休息时间';

  @override
  String get planEyebrow => '您的计划';

  @override
  String planReadyTitle(String name) {
    return '$name，您的计划已就绪';
  }

  @override
  String planGoalPaceSubtitle(String goal, String rate) {
    return '$goal · $rate节奏';
  }

  @override
  String get planEnergyTarget => '能量目标';

  @override
  String get planNutritionTarget => '营养目标';

  @override
  String get planMealSplitTitle => '建议餐次分配';

  @override
  String get morningSnack => '上午加餐';

  @override
  String get afternoonSnack => '下午加餐';

  @override
  String get planSafetyMaintenance => '为保障健康，您的每日热量目标已保持在维持水平。';

  @override
  String planSafetyFloor(int calories) {
    return '目标已保留在最低安全线（$calories 千卡/天），以避免能量缺口过大。';
  }

  @override
  String get planDisclaimer => '此为初步估算，请根据自身感受及专业建议适时调整。';

  @override
  String get continueWithGoogle => '使用 Google 继续';

  @override
  String get signInSaveHint => '登录以保存个人资料并同步饮食记录。';

  @override
  String get history => '历史';

  @override
  String get foodDiary => '饮食日志';

  @override
  String foodsCount(int count) {
    return '$count 项食物';
  }

  @override
  String get noFoodToday => '今天还没有记录食物';

  @override
  String get noFoodThisDay => '这一天没有记录食物';

  @override
  String get tapPlusFirstMeal => '点按营养页面中的 + 记录第一餐。';

  @override
  String get couldNotDeleteMeal => '无法删除餐食，请检查网络后重试。';

  @override
  String get chooseDiaryDate => '选择日记日期';

  @override
  String openMealTooltip(String meal) {
    return '打开$meal';
  }

  @override
  String addMealTooltip(String meal) {
    return '添加到$meal';
  }

  @override
  String get measurements => '身体测量';

  @override
  String get weight => '体重';

  @override
  String get weightGoal => '目标体重';

  @override
  String get dailyTargetAdjustsWeight => '每日目标会随体重自动调整';

  @override
  String get decreaseWeightTooltip => '减少 0.1 公斤';

  @override
  String get increaseWeightTooltip => '增加 0.1 公斤';

  @override
  String get fasting => '禁食';

  @override
  String get fastingPromoDesc => '管理您的禁食计划，规划并追踪每次禁食。';

  @override
  String get goToFasting => '进入禁食';

  @override
  String get water => '饮水';

  @override
  String waterCupSemantic(int index, int total) {
    return '第 $index/$total 杯水';
  }

  @override
  String get activities => '活动';

  @override
  String get kcalBurned => '消耗千卡';

  @override
  String get connect => '连接';

  @override
  String get trackStepsManually => '手动记录步数';

  @override
  String get healthConnectDenied => '未授予 Health Connect 权限。';

  @override
  String healthConnectSynced(int steps) {
    return '已从 Health Connect 同步 $steps 步。';
  }

  @override
  String get healthConnectSetupHint =>
      '请安装并设置 Health Connect，然后在其中关联 Samsung Health 等应用。';

  @override
  String get addActivity => '添加活动';

  @override
  String get custom => '自定义';

  @override
  String get searchActivities => '搜索活动';

  @override
  String get addPersonalActivity => '添加个人活动';

  @override
  String get activityName => '活动名称';

  @override
  String get duration => '时长';

  @override
  String get distance => '距离';

  @override
  String get note => '备注';

  @override
  String get howWasYourDay => '您今天感觉如何？';

  @override
  String get addNote => '添加笔记';

  @override
  String get addANote => '写点备注';

  @override
  String get saveNote => '保存备注';

  @override
  String get trackFeelings => '记录您的健康与心情';

  @override
  String get mood1 => '不太好';

  @override
  String get mood2 => '一般';

  @override
  String get mood3 => '不错';

  @override
  String get mood4 => '很好';

  @override
  String get mood5 => '极佳';

  @override
  String get deleteMealTitle => '删除此餐食？';

  @override
  String deleteMealConfirm(String name) {
    return '从饮食记录中删除“$name”？';
  }

  @override
  String get cameraTitle => '食物识别';

  @override
  String get cameraNoDevice => '此设备未找到摄像头。';

  @override
  String get cameraPermissionDenied => 'YakurtLife 需要相机权限，请在手机设置中开启。';

  @override
  String get cameraOpenFailed => '无法在此设备上打开相机。';

  @override
  String get cameraOpening => '正在打开相机…';

  @override
  String get cameraNotReady => '相机尚未就绪，请稍后再试。';

  @override
  String get cameraCaptureFailed => '无法拍照，请重试。';

  @override
  String get cameraGalleryFailed => '无法打开相册，请在设置中检查权限。';

  @override
  String get cameraEmptyConverted => '转换后的图片为空，请重新拍摄或选择。';

  @override
  String get cameraUnsupportedImage => '无法处理此图片，请选择 JPEG/PNG/WebP 或直接拍摄。';

  @override
  String get cameraFrameHint => '将食物放入框内并点击拍摄';

  @override
  String get cameraAiNote => '照片将发送至 AI 以估算营养成分';

  @override
  String get cameraGallery => '相册';

  @override
  String get cameraTips => '提示';

  @override
  String get cameraAnalyzing => '正在分析…';

  @override
  String get cameraPreparingImage => '正在处理图片…';

  @override
  String get cameraCalculating => '正在估算热量与营养…';

  @override
  String get upgradePro => '升级 Pro';

  @override
  String get cameraTipsTitle => '获得最佳效果的建议';

  @override
  String get cameraTip1 => '从上方拍摄以完整呈现整道菜';

  @override
  String get cameraTip2 => '确保光线充足，避免逆光拍摄';

  @override
  String get cameraTip3 => '可放置参照物帮助 AI 估算分量';

  @override
  String get cameraTip4 => '每张照片尽量聚焦一道主菜';

  @override
  String get cameraTip5 => '避免隔着玻璃或包装拍摄';

  @override
  String get cameraTip6 => '小份食物请凑近拍摄以便清晰识别';

  @override
  String get analysisBadge => '分析结果';

  @override
  String get editResultTooltip => '编辑结果';

  @override
  String get mealSectionLabel => '餐次';

  @override
  String get nutritionInfo => '营养信息';

  @override
  String get resultDisclaimer => '营养估算可能存在误差，保存前您可自行修改。';

  @override
  String get savedToDiary => '已保存到日记';

  @override
  String get savingEllipsis => '保存中…';

  @override
  String get saveToDiary => '保存到日记';

  @override
  String mealSavedToast(String name) {
    return '已将 $name 保存到日记。';
  }

  @override
  String get shareAnalysisFooter => '营养估算 · YakurtLife';

  @override
  String get sharePrepareFailed => '无法生成分享图片。';

  @override
  String get feedbackThanks => '感谢反馈，这将帮助我们改进食物估算。';

  @override
  String get feedbackQuestion => '此估算结果准确吗？';

  @override
  String get needsCorrection => '需要修正';

  @override
  String get whatWasWrong => '哪里不太准确？';

  @override
  String get reasonWrongFood => '食物识别错误';

  @override
  String get reasonPortion => '份量不准';

  @override
  String get reasonNutrition => '营养数值不准';

  @override
  String get feedbackSendFailed => '无法发送反馈。';

  @override
  String get editEstimateTitle => '编辑估算值';

  @override
  String get foodNameLabel => '食物名称';

  @override
  String get servingLabel => '份';

  @override
  String get editValidationError => '请检查食物名称、份量和营养数值。';

  @override
  String get searchFoodOnline => '在线搜索食物';

  @override
  String get foodsHeading => '常见食物';

  @override
  String get onlineResults => '在线搜索结果';

  @override
  String get noFoodFound => '未找到食物，请尝试英文名称或手动添加。';

  @override
  String get barcodeLookupTitle => '条码查询';

  @override
  String get barcodeInputLabel => '输入商品条码';

  @override
  String get lookupAction => '查询';

  @override
  String get barcodeNotFound => '未找到该条码对应的商品。';

  @override
  String get nutritionPer100g => '每 100 克估算营养';

  @override
  String get servingRangeError => '请输入 1 到 3000 克之间的份量。';

  @override
  String get addToDiary => '添加到日记';

  @override
  String addedToMealToast(String food, String meal) {
    return '已将 $food 添加到$meal';
  }

  @override
  String get voiceInputTip => '点击搜索框并使用键盘麦克风进行语音输入。';

  @override
  String get fastingSubtitle => '追踪您的进食与禁食窗口';

  @override
  String get fastingActiveBadge => '禁食中';

  @override
  String get fastingPlanBadge => '今日计划';

  @override
  String get fastedLabel => '已禁食';

  @override
  String get fastingHoursLabel => '禁食小时';

  @override
  String fastingWindowActive(String start, String end) {
    return '开始 $start · 预计结束 $end';
  }

  @override
  String fastingScheduleInfo(int fast, int eat) {
    return '$fast:$eat 计划 · 禁食 $fast 小时，进食 $eat 小时';
  }

  @override
  String fastingSavedToast(String duration) {
    return '已保存 $duration 禁食记录';
  }

  @override
  String get endFasting => '结束禁食';

  @override
  String get startFasting => '开始禁食';

  @override
  String get chooseFastingSchedule => '选择禁食计划';

  @override
  String get fastingExampleHint => '例如 16:8 表示禁食 16 小时，在 8 小时窗口内进食。';

  @override
  String get fastingHistoryEmpty => '已完成的禁食记录将显示在这里。';

  @override
  String get fastingTipTitle => '循序渐进';

  @override
  String get fastingTipBody => '选择适合您日常作息的时间窗口，如有不适可随时停止。';

  @override
  String get chooseDate => '选择日期';

  @override
  String get activeDaysLabel => '活跃';

  @override
  String activeDaysCount(int count) {
    return '$count 天';
  }

  @override
  String get greenDaysLabel => '达标日';

  @override
  String get shareSuccess => '分享你的进步';

  @override
  String get noMealsRecordedDay => '当天没有记录餐食。';

  @override
  String get viewDayDetails => '查看每日详情';

  @override
  String get noMealsForSlot => '该餐暂未记录食物。';

  @override
  String get trackNow => '立即记录';

  @override
  String get addMore => '继续添加';

  @override
  String get shareToApps => '分享到其他应用';

  @override
  String get activityCaloriesBurned => '活动消耗热量';

  @override
  String get remainingCalories => '剩余热量';

  @override
  String get noNutritionDataDay => '该日暂无营养数据。';

  @override
  String get noFoodLoggedYet => '还没有记录食物。';

  @override
  String get editServing => '编辑份量';

  @override
  String get editServingHint => '调整份量后，热量和营养素会按比例更新。';

  @override
  String get approximateWeight => '估计重量';

  @override
  String get amount => '数量';

  @override
  String get unit => '单位';

  @override
  String get servingSaveFailed => '无法保存份量更改。';

  @override
  String get unitEggs => '鸡蛋';

  @override
  String get unitPieces => '个/块';

  @override
  String get unitCup => '杯';

  @override
  String get unitTbsp => '汤匙';

  @override
  String get unitTsp => '茶匙';

  @override
  String get streakAndDiamonds => '连续记录与钻石';

  @override
  String get yourNextMilestone => '下一个里程碑';

  @override
  String get thisWeek => '本周';

  @override
  String get todaysDiamondChests => '今日钻石宝箱';

  @override
  String get chestsHint => '记录早餐、午餐或晚餐即可解锁宝箱。点击领取以保存钻石。';

  @override
  String get chestClaimedToast => '已将 5 颗钻石加入余额！';

  @override
  String get streakShop => '连续记录商店';

  @override
  String get shieldAddedToast => '连续记录护盾已加入库存。';

  @override
  String get shieldLimitToast => '最多可持有 2 个护盾。';

  @override
  String get shieldNeedDiamondsToast => '需要 60 颗钻石才能兑换护盾。';

  @override
  String get rewardsSyncNote => '奖励已与您的账号同步。护盾会自动保护漏记的一天。';

  @override
  String get chestMorningTitle => '晨间活力宝箱';

  @override
  String get chestMorningSub => '记录早餐即可解锁。';

  @override
  String get chestMiddayTitle => '午间平衡宝箱';

  @override
  String get chestMiddaySub => '记录午餐或加餐即可解锁。';

  @override
  String get chestEveningTitle => '晚间活力宝箱';

  @override
  String get chestEveningSub => '记录晚餐即可解锁。';

  @override
  String get dayStreak => '天连续记录';

  @override
  String get loggedTodayTitle => '今天已记录食物，继续保持！';

  @override
  String get trackFoodStreakTitle => '记录一道食物，保持连续记录！';

  @override
  String get loggedTodaySub => '明天再来点亮下一朵火焰。';

  @override
  String get trackFoodStreakSub => '每天记录一份食物，让火焰持续燃烧。';

  @override
  String get longestStreak => '最长连续记录';

  @override
  String milestoneDays(int target) {
    return '$target 天里程碑';
  }

  @override
  String reachTargetEarn(int target, int reward) {
    return '达成 $target 天可获得 $reward 颗钻石';
  }

  @override
  String get claimed5Diamonds => '已领取 · 5 颗钻石';

  @override
  String get claim5Diamonds => '领取 5 颗钻石';

  @override
  String get collected => '已收集';

  @override
  String get locked => '未解锁';

  @override
  String get streakShield => '连续记录护盾';

  @override
  String get streakShieldDesc => '漏记一天时保护你的连续记录。';

  @override
  String get owned => '持有';

  @override
  String get getAction => '获取';

  @override
  String get accountAndGoals => '账户与目标';

  @override
  String get settings => '设置';

  @override
  String get weightProgress => '体重进度';

  @override
  String get addFirstWeight => '添加首次体重，开始追踪进度';

  @override
  String get entries => '次记录';

  @override
  String get previous => '上次';

  @override
  String get weightSavedDevice => '体重数据保存在此设备上。';

  @override
  String get dailyGoal => '每日目标';

  @override
  String get nutritionGoals => '营养目标';

  @override
  String get overview => '概览';

  @override
  String get aboutYakurtLife => '关于 YakurtLife';

  @override
  String get yourNutritionCompanion => '你的营养助手';

  @override
  String get signOut => '退出登录';

  @override
  String get signOutOnDevice => '退出此设备上的账号';

  @override
  String get updateWeight => '更新体重';

  @override
  String get calorieGoal => '卡路里目标';

  @override
  String get dailyCalories => '每日卡路里';

  @override
  String get signOutQuestion => '要退出登录吗？';

  @override
  String get signOutReenterHint => '你可以随时重新使用 Google 登录。';

  @override
  String get stay => '留下';

  @override
  String get adminCenter => '管理中心';

  @override
  String get adminCenterSubtitle => '管理用户并查看产品指标';

  @override
  String get buddyTitle => '一起养成健康习惯';

  @override
  String get buddySubtitle => '邀请朋友一起追踪目标';

  @override
  String get inviteCopied => '邀请已复制';

  @override
  String get invite => '邀请';

  @override
  String get inviteShareMessage => '和我一起用 YakurtLife 追踪营养吧！';

  @override
  String get yakurtLifeAccount => 'YakurtLife 账号';

  @override
  String get googleConnected => '已连接 Google';

  @override
  String get energy => '能量';

  @override
  String get foodsLogged => '已记录食物';

  @override
  String get kcalToday => '今日千卡';

  @override
  String get settingsAccount => '账号';

  @override
  String get settingsMyGoals => '我的目标';

  @override
  String get settingsDiaryWater => '日记与饮水追踪';

  @override
  String get settingsReminders => '提醒';

  @override
  String get settingsUnits => '单位';

  @override
  String get settingsFoodCountry => '食谱国家/地区';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsAppearance => '外观';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get settingsHelpFaq => '帮助与常见问题';

  @override
  String get needHelp => '需要帮助？';

  @override
  String get contactSupport => '请联系支持邮箱 support@yakurtlife.com。';

  @override
  String get friendlyCompanion => '您的贴心营养伙伴。';

  @override
  String get userId => '用户 ID';

  @override
  String get emailAddress => '电子邮箱';

  @override
  String get subscription => '订阅';

  @override
  String get manageProPlan => '管理您的 YakurtLife Pro 订阅';

  @override
  String get resetSubtitle => '清除记录数据并重新开始';

  @override
  String get logOut => '退出登录';

  @override
  String get logOutSubtitle => '在此设备上退出当前账号';

  @override
  String get deleteAccount => '删除账号';

  @override
  String get deleteAccountSubtitle => '永久删除您的账号和所有数据';

  @override
  String get resetAccountTitle => '重置账号数据？';

  @override
  String get resetAccountMessage => '此操作会清除您的资料、饮食记录、体重历史、奖励与扫描记录，但保留账号和订阅。';

  @override
  String get deleteAccountTitle => '确定删除您的账号吗？';

  @override
  String get deleteAccountMessage => '此操作将永久删除账号及其所有数据。';

  @override
  String get uploadProfilePhoto => '上传头像';

  @override
  String get firstName => '名';

  @override
  String get lastName => '姓';

  @override
  String get city => '城市';

  @override
  String get sex => '性别';

  @override
  String get female => '女';

  @override
  String get male => '男';

  @override
  String get preferNotToSay => '不愿透露';

  @override
  String get dietaryPreference => '饮食偏好';

  @override
  String get noPreference => '没有偏好';

  @override
  String get vegetarian => '素食';

  @override
  String get vegan => '纯素';

  @override
  String get glutenFree => '无麸质';

  @override
  String get dairyFree => '无乳制品';

  @override
  String get dateOfBirth => '出生日期';

  @override
  String get notSet => '未设置';

  @override
  String get height => '身高';

  @override
  String get loseWeight => '减重';

  @override
  String get eatHealthier => '吃得更健康';

  @override
  String get gainWeight => '增重';

  @override
  String get buildMuscle => '增肌';

  @override
  String get startingWeight => '初始体重';

  @override
  String get goalWeight => '目标体重';

  @override
  String get activityLevel => '活动水平';

  @override
  String get sedentary => '久坐少动';

  @override
  String get light => '轻度活动';

  @override
  String get moderate => '中度活动';

  @override
  String get active => '活跃';

  @override
  String get veryActive => '极高活动量';

  @override
  String get weeklyGoal => '每周目标';

  @override
  String get slowAndSteady => '循序渐进';

  @override
  String get balanced => '均衡';

  @override
  String get ambitious => '进取';

  @override
  String get stepsLabel => '步数';

  @override
  String get dailyCalorieGoal => '每日热量目标';

  @override
  String get waterGoal => '饮水目标';

  @override
  String get waterGoalSub => '更改每日饮水目标';

  @override
  String get diarySub => '饮食历史与每日营养总计';

  @override
  String get waterGoalMl => '饮水目标 (ml)';

  @override
  String get waterGoalOz => '饮水目标 (fl oz)';

  @override
  String get remindersEnabled => '开启提醒';

  @override
  String get remindersMealsHint => '选择希望提醒的餐次';

  @override
  String get reminderSchedule => '提醒计划';

  @override
  String get reminderNotEnabled => '此版本暂未开启本地通知调度。';

  @override
  String get unitsMetric => '公制 · kg, cm, ml';

  @override
  String get unitsImperial => '英制 · lb, in, fl oz';

  @override
  String get chooseRecipeCountry => '选择在“发现”中使用的食谱国家/地区。';

  @override
  String get completeProfileFirst => '请先完善您的个人资料。';

  @override
  String get profileSaved => '个人资料已保存。';

  @override
  String get welcomeToRecipes => '欢迎来到食谱！';

  @override
  String get recipesIntro1 => '让烹饪体验成为愉快而有收获的旅程。';

  @override
  String get recipesIntro2 => '先回答几个关于烹饪习惯和偏好的问题吧。';

  @override
  String get showMeRecipes => '查看食谱';

  @override
  String get cookingLevelQuestion => '你的烹饪水平如何？';

  @override
  String get cookingTimeQuestion => '你有多少时间？';

  @override
  String get foodPrefQuestion => '你喜欢哪种食物？';

  @override
  String get canChangePrefsAnytime => '你可以随时更改这些偏好。';

  @override
  String get wizardBeginner => '初学者';

  @override
  String get wizardBeginnerSub => '我正在学习基础知识';

  @override
  String get wizardHomeCook => '家常烹饪';

  @override
  String get wizardHomeCookSub => '我会做熟悉的菜';

  @override
  String get wizardConfident => '熟练';

  @override
  String get wizardConfidentSub => '我喜欢尝试新技巧';

  @override
  String get wizardUnder20 => '20分钟以内';

  @override
  String get wizardUnder20Sub => '快捷食谱';

  @override
  String get wizardUnder45 => '45分钟以内';

  @override
  String get wizardUnder45Sub => '多花一点时间';

  @override
  String get wizardAnyTime => '不限时间';

  @override
  String get wizardAnyTimeSub => '时间不限';

  @override
  String get wizardShowAllSub => '显示所有食谱';

  @override
  String get wizardPlantForwardSub => '以植物为主的创意';

  @override
  String get wizardPlantBasedSub => '植物性食谱';

  @override
  String get filterRecipes => '筛选食谱';

  @override
  String get filterMetadataNote => '筛选基于现有食谱标题、分类与食材信息。';

  @override
  String seeRecipesCount(int count) {
    return '查看 $count 道食谱';
  }

  @override
  String get groceryList => '购物清单';

  @override
  String get clearAll => '全部清除';

  @override
  String get emptyGroceryHint => '从食谱添加食材后，它们会显示在这里。';

  @override
  String itemsCheckedCount(int checked, int total) {
    return '已勾选 $checked/$total 项';
  }

  @override
  String get removeItem => '删除项目';

  @override
  String get finishShopping => '完成采购 · 清除已勾选项';

  @override
  String get searchRecipesHint => '搜索世界各地的食谱';

  @override
  String get findRecipesFromPhoto => '拍照识别食材并推荐食谱';

  @override
  String get discover => '发现';

  @override
  String get myFavorites => '我的收藏';

  @override
  String get popularCategories => '热门类别';

  @override
  String get exploreByCountry => '按国家探索';

  @override
  String recipeDatabaseLabel(String country) {
    return '食谱库：$country';
  }

  @override
  String recipesFromCountry(String country) {
    return '$country风味食谱';
  }

  @override
  String get searchResults => '搜索结果';

  @override
  String get noFavoriteRecipes => '还没有收藏的食谱。';

  @override
  String get noRecipesFound => '没有找到食谱。';

  @override
  String get themealdbFooter => '食谱来自 TheMealDB · 部分食谱未提供营养数据。';

  @override
  String get recipeCatalogError => '无法连接食谱目录，请检查网络连接。';

  @override
  String get recipeLoadError => '无法加载这些食谱，请重试。';

  @override
  String get recipeCategoryError => '无法加载此类别，请重试。';

  @override
  String get recipeSearchError => '在线搜索暂时不可用。';

  @override
  String get recipeDetailsUnavailable => '暂时无法获取食谱详情。';

  @override
  String get translatingRecipe => '正在翻译食谱…';

  @override
  String get translationUnavailable => '暂时无法翻译，正在显示原文。';

  @override
  String get ingredients => '食材';

  @override
  String get cookingSteps => '烹饪步骤';

  @override
  String get sourceLabel => '来源';

  @override
  String get addIngredientsToBasket => '将食材加入清单';

  @override
  String get addIngredientsToGrocery => '将食材添加到购物清单';

  @override
  String get ingredientsAddedToast => '已将食材添加到购物清单。';

  @override
  String get recipeDetailsAction => '查看食谱详情';

  @override
  String get addFavoriteTooltip => '添加到收藏';

  @override
  String get removeFavoriteTooltip => '取消收藏';

  @override
  String get themealdbDetailNote => '烹饪说明来自 TheMealDB。营养信息可能暂缺。';

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseFromGallery => '从相册选择';

  @override
  String get recipesFromIngredients => '根据食材推荐的食谱';

  @override
  String get iCanSee => '识别到的食材';

  @override
  String get aiRecipeDisclaimer => '营养信息为 AI 估算，烹饪前请核对食材和步骤。';

  @override
  String get filterGroupPrep => '烹饪方式';

  @override
  String get filterGroupDiets => '饮食方式';

  @override
  String get filterGroupOther => '其他';

  @override
  String get catChicken => '鸡肉';

  @override
  String get catSeafood => '海鲜';

  @override
  String get catSnack => '零食';

  @override
  String get catDessert => '甜点';

  @override
  String get catSalad => '沙拉';

  @override
  String get catShake => '奶昔';

  @override
  String get catSoup => '汤';

  @override
  String get catSmoothie => '果昔';

  @override
  String get prepQuick => '快速烹制';

  @override
  String get prepOnTheGo => '便携快手';

  @override
  String get prepFewIngredients => '少食材';

  @override
  String get prepBaking => '烘焙';

  @override
  String get prepCasserole => '砂锅/焗烤';

  @override
  String get prepEasy => '简单';

  @override
  String get prepBasic => '基础';

  @override
  String get dietLowCarb => '低碳水';

  @override
  String get dietLowFat => '低脂';

  @override
  String get dietHighProtein => '高蛋白';

  @override
  String get dietHighFiber => '高纤维';

  @override
  String get dietCleanEating => '清洁饮食';

  @override
  String get dietKetogenic => '生酮';

  @override
  String get dietPescatarian => '鱼素';

  @override
  String get dietSugarFree => '无糖';

  @override
  String get dietLactoseFree => '无乳糖';

  @override
  String get dietGlutenFree => '无麸质';

  @override
  String get dietDetox => '轻断食排毒';

  @override
  String get ingVegetables => '蔬菜';

  @override
  String get ingFruits => '水果';

  @override
  String get ingMeat => '肉类';

  @override
  String get ingFish => '鱼类';

  @override
  String get ingSweet => '甜食';

  @override
  String get otherChristmas => '圣诞节';

  @override
  String get countryAmerican => '美国';

  @override
  String get countryBritish => '英国';

  @override
  String get countryCanadian => '加拿大';

  @override
  String get countryChinese => '中国';

  @override
  String get countryCroatian => '克罗地亚';

  @override
  String get countryDutch => '荷兰';

  @override
  String get countryEgyptian => '埃及';

  @override
  String get countryFilipino => '菲律宾';

  @override
  String get countryFrench => '法国';

  @override
  String get countryGreek => '希腊';

  @override
  String get countryIndian => '印度';

  @override
  String get countryIrish => '爱尔兰';

  @override
  String get countryItalian => '意大利';

  @override
  String get countryJamaican => '牙买加';

  @override
  String get countryJapanese => '日本';

  @override
  String get countryKenyan => '肯尼亚';

  @override
  String get countryMalaysian => '马来西亚';

  @override
  String get countryMexican => '墨西哥';

  @override
  String get countryMoroccan => '摩洛哥';

  @override
  String get countryPolish => '波兰';

  @override
  String get countryPortuguese => '葡萄牙';

  @override
  String get countryRussian => '俄罗斯';

  @override
  String get countrySpanish => '西班牙';

  @override
  String get countryThai => '泰国';

  @override
  String get countryTunisian => '突尼斯';

  @override
  String get countryTurkish => '土耳其';

  @override
  String get countryUkrainian => '乌克兰';

  @override
  String get countryVietnamese => '越南';

  @override
  String get yakurtLifePro => 'YakurtLife Pro';

  @override
  String get proHeroTitle => '为你的目标再添一份助力';

  @override
  String get proHeroSubtitle => '轻松记录营养，陪伴习惯成长。';

  @override
  String get monthlyPlan => '月度方案';

  @override
  String get cancelAnytime => '可随时取消';

  @override
  String get perMonth => '/ 月';

  @override
  String get targetPriceNote => '目标价格。设置付款后，Google Play 会显示当地价格。';

  @override
  String get proFeatureScansTitle => '每天 30 次 AI 食物分析';

  @override
  String proFeatureScansSub(int count) {
    return '免费版每日包含 $count 次扫描。';
  }

  @override
  String get proFeatureRecipesTitle => '以你的语言查看食谱';

  @override
  String get proFeatureRecipesSub => '翻译和营养建议一目了然。';

  @override
  String get proFeatureRestoreTitle => '在其他设备恢复订阅';

  @override
  String get proFeatureRestoreSub => 'Pro 权益与你的 YakurtLife 账号关联。';

  @override
  String get proIsActive => 'Pro 已启用';

  @override
  String get subscriptionVerified => '订阅已验证';

  @override
  String proAccessThrough(String date) {
    return 'Pro 有效期至 $date';
  }

  @override
  String get playBillingUnavailable => '此设备无法使用 Google Play 结算。';

  @override
  String get playSubUnavailable =>
      '订阅暂不可用。请先在 Play Console 创建，并通过 Play 测试渠道安装应用。';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get playBillingFooter =>
      '由 Google Play 按月计费，以结账时显示的价格为准，可在 Google Play 中随时管理或取消。';

  @override
  String get playCouldNotStart => 'Google Play 无法启动购买流程。';

  @override
  String get playPending => 'Google Play 付款确认中。';

  @override
  String get proActivated => 'YakurtLife Pro 已激活。';

  @override
  String get purchaseFailed => '购买失败。';

  @override
  String get adminUnavailable => '此账号无管理权限。';

  @override
  String get adminNoPermissions => '未分配管理权限。';

  @override
  String get adminAiFeedback => 'AI 反馈';

  @override
  String get adminUsers => '用户';

  @override
  String get adminAudit => '审计日志';

  @override
  String get adminLast30Days => '最近 30 天';

  @override
  String get adminTotalUsers => '总用户数';

  @override
  String get adminNewUsers => '新增用户';

  @override
  String get adminAiScans => 'AI 扫描次数';

  @override
  String get adminScansToday => '今日扫描';

  @override
  String get adminFeedbackResponses => '反馈回复数';

  @override
  String get adminAccuracyFeedback => '准确率反馈';

  @override
  String get adminProSubscribers => 'Pro 订阅用户';

  @override
  String get adminProConversion => 'Pro 转化率';

  @override
  String get adminAggregatedNote => '指标已汇总，此处不显示个人餐食和体重记录。';

  @override
  String get adminResponses => '回复数';

  @override
  String get adminMarkedAccurate => '标记为准确';

  @override
  String get adminReportedIssue => '报告的问题';

  @override
  String get adminNoIssues => '此期间无问题报告。';

  @override
  String get adminAggregateFeedbackNote => '仅显示汇总反馈，不公开个人用户或餐食。';

  @override
  String get adminDisableAccount => '停用账号';

  @override
  String get adminEnableAccount => '启用账号';

  @override
  String get adminSearchHint => '搜索姓名或邮箱';

  @override
  String get adminLoadError => '无法加载此管理视图。';

  @override
  String get shareFreshStart => '全新的开始，从每一餐做起。';

  @override
  String get shareTrackedWith => '由 YakurtLife 记录';

  @override
  String get shareCelebrateHeading => '值得庆祝的一天';

  @override
  String shareSuccessSub(String date, int activeDays) {
    return '$date · $activeDays 个活跃日';
  }

  @override
  String shareSuccessFooter(int meals, int greenDays, String weightChange) {
    return '$meals 餐 · $greenDays 达标日 · $weightChange 公斤 · YakurtLife';
  }

  @override
  String get shareMyProgress => '我的 YakurtLife 进度';

  @override
  String get shareDefaultQuote => '美好的一天始于微小选择';

  @override
  String shareKcalGoal(int goal) {
    return '千卡 / 目标 $goal 千卡';
  }

  @override
  String shareAboveGoal(int diff) {
    return '超出 $diff 千卡';
  }

  @override
  String shareToGoal(int diff) {
    return '距目标还差 $diff 千卡';
  }

  @override
  String get shareTodaysPlate => '今日餐盘';

  @override
  String get syncPendingBadge => '待同步';

  @override
  String get syncFailedBadge => '同步失败';

  @override
  String syncBannerPending(int count) {
    return '$count 项更改待同步';
  }

  @override
  String get syncBannerSyncing => '正在同步更改...';

  @override
  String syncBannerFailed(int count) {
    return '$count 项同步失败';
  }

  @override
  String get syncBannerPausedAuth => '请重新登录以继续同步';

  @override
  String get syncNowAction => '立即同步';

  @override
  String get syncReviewAction => '查看';

  @override
  String get syncFailedSheetTitle => '同步失败的项目';

  @override
  String get syncDiscardAction => '丢弃';

  @override
  String get syncFailedItemHint => '服务器拒绝了此项目。您可以重试或丢弃它。';

  @override
  String get barcodeScannerTitle => '扫描条形码';

  @override
  String get barcodeScannerHint => '将相机对准食品条形码';

  @override
  String get barcodeEnterManually => '手动输入条码';

  @override
  String get barcodeToggleFlash => '切换闪光灯';

  @override
  String get barcodeCameraDenied => '扫描条形码需要相机权限。您仍可手动输入条码。';

  @override
  String get barcodeCameraPermanentlyDenied => '相机权限已被永久拒绝。请前往设置开启，或手动输入条形码。';

  @override
  String get openSettingsAction => '打开设置';

  @override
  String get barcodeMissingNutrition =>
      '已找到该产品，但 OpenFoodFacts 缺少营养数据。您可以手动输入。';

  @override
  String barcodeNotFoundManualHint(String code) {
    return '未找到条码 $code 对应的产品。您可以手动输入该食物。';
  }

  @override
  String get enterFoodManually => '手动输入食物';

  @override
  String get manualFoodTitle => '手动添加食物';

  @override
  String nutritionPerServing(String serving) {
    return '每份 ($serving)';
  }

  @override
  String get nutritionUnitPer100g => '每 100 克';

  @override
  String get nutritionUnitPerServing => '按份计算';

  @override
  String get servingsCountLabel => '份数';

  @override
  String get nutritionMissingValue => '未提供';

  @override
  String get reminderPermissionDenied => '通知权限已关闭。请允许通知以接收每日用餐提醒。';

  @override
  String get reminderPermissionPermanentlyDenied => '系统设置中已阻止通知权限。请打开设置以允许提醒。';

  @override
  String get reminderActiveSummary => '已安排每日用餐提醒（近似时间送达以节省电量）。';

  @override
  String get reminderChannelName => '用餐提醒';

  @override
  String get reminderChannelDesc => '每日提醒您在 YakurtLife 记录餐食';

  @override
  String get reminderBreakfastTitle => '早餐时间到了';

  @override
  String get reminderBreakfastBody => '在 YakurtLife 记录您的早餐，保持今日营养达标。';

  @override
  String get reminderLunchTitle => '午餐时间到了';

  @override
  String get reminderLunchBody => '别忘了在 YakurtLife 记录您的午餐。';

  @override
  String get reminderDinnerTitle => '晚餐时间到了';

  @override
  String get reminderDinnerBody => '在 YakurtLife 记录晚餐，完成今日饮食日记。';

  @override
  String reminderTimeLabel(String time) {
    return '每天 $time';
  }

  @override
  String get voiceListening => '正在聆听…请说出食物名称';

  @override
  String get voiceStopAction => '停止';

  @override
  String get voiceUnavailable => '您的设备不支持当前语言的语音搜索。';

  @override
  String get voiceMicDenied => '语音搜索需要麦克风权限。';

  @override
  String get voiceMicPermanentlyDenied => '麦克风权限已被永久拒绝。请前往设置开启语音搜索。';

  @override
  String get voiceTimeout => '未检测到语音。请靠近麦克风重试。';

  @override
  String get voiceError => '语音识别意外中断，请重试。';

  @override
  String get chartsProgressTitle => '进度图表';

  @override
  String get chartRange7Days => '7 天';

  @override
  String get chartRange30Days => '30 天';

  @override
  String get chartWeightTrendTitle => '体重趋势';

  @override
  String get chartWeightEmptyTitle => '带日期的体重记录不足';

  @override
  String get chartWeightEmptyBody => '至少记录 2 条带日期的体重数据以查看趋势，不含日期的旧记录不会显示。';

  @override
  String chartWeightSemantics(int count, String latest) {
    return '体重趋势图，共 $count 条带日期记录，最新 $latest 千克。';
  }

  @override
  String get chartCaloriesTitle => '热量与宏量营养素';

  @override
  String chartGoalLineLabel(String kcal) {
    return '目标：$kcal 千卡';
  }

  @override
  String get chartCaloriesEmptyTitle => '该时间段内暂无营养记录';

  @override
  String get chartCaloriesEmptyBody => '记录餐食后即可在此查看每日热量和营养素分布。';

  @override
  String chartCaloriesSemantics(int days, String avg, String goal) {
    return '最近 $days 天热量图。有记录日期日均 $avg 千卡，目标 $goal 千卡。';
  }

  @override
  String get chartMacrosBreakdown => '日均营养素（有记录日）';

  @override
  String chartTargetWeightLabel(String weight) {
    return '目标：$weight 千克';
  }

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingSexAgeTitle => '性别与年龄';

  @override
  String get onboardingSexAgeSubtitle => '仅用于计算安全的每日热量目标。';

  @override
  String get onboardingHeightWeightTitle => '身高与当前体重';

  @override
  String get onboardingHeightWeightSubtitle => '用于估算每日能量需求，可随时在设置中修改。';

  @override
  String get onboardingPaceSectionTitle => '每周进度';

  @override
  String get onboardingNameSkipHint => '可选 — 你可以跳过或稍后在设置中修改。';

  @override
  String get tryWithoutSignIn => '免登录试用';

  @override
  String get guestModeBadge => '访客模式';

  @override
  String get guestDefaultName => '访客';

  @override
  String get guestLocalOnlyTitle => '仅保存在本设备';

  @override
  String get guestLocalOnlyNotice =>
      '访客数据仅保存在本设备，卸载应用后将会丢失。随时使用 Google 登录以备份数据。';

  @override
  String get guestBannerCompact => '访客模式 · 仅保存在本设备';

  @override
  String get guestSignInToBackup => '登录以备份';

  @override
  String get guestSignInAction => '使用 Google 登录';

  @override
  String guestFeatureRequiresAccountTitle(String feature) {
    return '登录后可使用$feature';
  }

  @override
  String get guestFeatureRequiresAccountBody =>
      '此功能需要 YakurtLife 账号。使用 Google 登录即可解锁并备份你当前的本地记录。';

  @override
  String get guestFeatureAiScan => 'AI 拍照识别';

  @override
  String get guestFeatureRewards => '连击与奖励';

  @override
  String get guestFeaturePro => 'YakurtLife Pro';

  @override
  String get guestFeatureRecipePhoto => 'AI 看图推荐食谱';

  @override
  String get guestMergedServerProfileKept =>
      '已登录！已保留你账号原有的个人资料（未覆盖为访客资料），可在设置中修改。';

  @override
  String get guestMergedSuccess => '已登录！你的访客数据已合并到账号并加入同步队列。';

  @override
  String get guestMergeFailed => '暂时无法合并访客数据，本设备上的访客数据仍然安全保留。';

  @override
  String get guestOpenProfileSettings => '打开设置';

  @override
  String get guestClearDataTitle => '清除访客数据';

  @override
  String get guestClearDataSubtitle => '删除本设备上保存的所有访客记录';

  @override
  String get guestClearDataMessage => '本设备上访客模式保存的所有餐食、体重、饮水和活动记录将被永久删除。';
}
