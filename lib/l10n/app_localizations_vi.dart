// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'YakurtLife';

  @override
  String get navDiary => 'Nhật ký';

  @override
  String get navRecipes => 'Công thức';

  @override
  String get navProfile => 'Hồ sơ';

  @override
  String get navPro => 'Pro';

  @override
  String get today => 'Hôm nay';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String get summary => 'Tổng quan';

  @override
  String get details => 'Chi tiết';

  @override
  String get eaten => 'Đã nạp';

  @override
  String get remaining => 'Còn lại';

  @override
  String get burned => 'Đã đốt';

  @override
  String get nutrition => 'Dinh dưỡng';

  @override
  String get more => 'Thêm';

  @override
  String get breakfast => 'Bữa sáng';

  @override
  String get lunch => 'Bữa trưa';

  @override
  String get dinner => 'Bữa tối';

  @override
  String get snacks => 'Bữa phụ';

  @override
  String get calories => 'Calo';

  @override
  String get protein => 'Chất đạm';

  @override
  String get carbs => 'Tinh bột';

  @override
  String get carbohydrates => 'Tinh bột';

  @override
  String get fat => 'Chất béo';

  @override
  String get totalFat => 'Tổng chất béo';

  @override
  String get kcal => 'kcal';

  @override
  String get kcalPerDay => 'kcal / ngày';

  @override
  String get goal => 'Mục tiêu';

  @override
  String get meals => 'Các bữa ăn';

  @override
  String get cancel => 'Hủy';

  @override
  String get save => 'Lưu';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get close => 'Đóng';

  @override
  String get retry => 'Thử lại';

  @override
  String get edit => 'Sửa';

  @override
  String get delete => 'Xóa';

  @override
  String get add => 'Thêm';

  @override
  String get apply => 'Áp dụng';

  @override
  String get done => 'Xong';

  @override
  String doneCount(int count) {
    return 'Xong · đã thêm $count';
  }

  @override
  String get back => 'Quay lại';

  @override
  String get continueBtn => 'Tiếp tục';

  @override
  String get getStarted => 'Bắt đầu';

  @override
  String get reset => 'Đặt lại';

  @override
  String get update => 'Cập nhật';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get camera => 'Camera';

  @override
  String get barcode => 'Mã vạch';

  @override
  String get voiceText => 'Giọng nói/Văn bản';

  @override
  String get share => 'Chia sẻ';

  @override
  String get preparingShare => 'Đang tạo ảnh chia sẻ…';

  @override
  String get errorTitle => 'Lỗi';

  @override
  String get loadingEllipsis => 'Đang tải…';

  @override
  String get notSignedIn => 'Chưa đăng nhập';

  @override
  String get yes => 'Có';

  @override
  String get other => 'Khác';

  @override
  String get stepsUnit => 'bước';

  @override
  String get daysUnit => 'ngày';

  @override
  String get minUnit => 'phút';

  @override
  String get cupsUnit => 'cốc';

  @override
  String get activeStatus => 'Hoạt động';

  @override
  String get disabledStatus => 'Đã khóa';

  @override
  String get errorDefault => 'Đã xảy ra sự cố kết nối. Vui lòng thử lại sau.';

  @override
  String get errorTimeout =>
      'Máy chủ phản hồi chậm. Vui lòng thử lại sau giây lát.';

  @override
  String get errorNetwork =>
      'Không có kết nối mạng hoặc máy chủ tạm thời không khả dụng.';

  @override
  String get errorUnauthorized =>
      'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.';

  @override
  String get errorRateLimited =>
      'Bạn đã dùng hết lượt phân tích món ăn hôm nay. Lượt mới sẽ có lúc 0 giờ.';

  @override
  String get errorImageTooLarge => 'Ảnh phải nhỏ hơn 150 KB.';

  @override
  String get errorProfileUnavailable => 'Không tìm thấy hồ sơ.';

  @override
  String get signInFailed => 'Đăng nhập thất bại. Vui lòng thử lại.';

  @override
  String get noSavedProfileFound =>
      'Không tìm thấy hồ sơ đã lưu cho tài khoản này. Hãy kiểm tra đúng tài khoản Google hoặc kết nối mạng rồi thử lại.';

  @override
  String get welcomeHeadline => 'Ăn uống cân bằng,\nđúng mục tiêu của bạn.';

  @override
  String get welcomeSubtitle =>
      'Ghi lại bữa ăn và theo dõi dinh dưỡng mỗi ngày.';

  @override
  String get welcomeBenefitPhoto => 'Phân tích món ăn từ ảnh';

  @override
  String get welcomeBenefitMacros => 'Theo dõi calo và macros';

  @override
  String get welcomeBenefitGoals => 'Mục tiêu phù hợp với bạn';

  @override
  String get welcomeHaveAccount => 'Tôi đã có tài khoản';

  @override
  String onboardingStepOf(int step, int total) {
    return 'Bước $step trên $total';
  }

  @override
  String get onboardingPrivacyHint =>
      'Thông tin này chỉ dùng để cá nhân hóa mục tiêu của bạn.';

  @override
  String get onboardingEyebrowGoal => 'MỤC TIÊU';

  @override
  String get onboardingEyebrowRate => 'NHỊP ĐỘ';

  @override
  String get onboardingEyebrowBody => 'THÔNG TIN CƠ THỂ';

  @override
  String get onboardingEyebrowTarget => 'MỤC TIÊU CỦA BẠN';

  @override
  String get onboardingEyebrowActivity => 'VẬN ĐỘNG';

  @override
  String get onboardingEyebrowDiet => 'THÓI QUEN ĂN UỐNG';

  @override
  String get onboardingEyebrowMeals => 'LỊCH ĂN';

  @override
  String get onboardingEyebrowRecovery => 'PHỤC HỒI';

  @override
  String get onboardingEyebrowPersonal => 'CÁ NHÂN HÓA';

  @override
  String get onboardingGoalTitle => 'Bạn muốn hướng tới điều gì?';

  @override
  String get onboardingGoalSubtitle =>
      'Chúng tôi sẽ cá nhân hóa kế hoạch theo mục tiêu của bạn.';

  @override
  String get onboardingRateTitle => 'Bạn muốn thay đổi với tốc độ nào?';

  @override
  String get onboardingRateSubtitle =>
      'Ước tính chỉ là điểm khởi đầu, bạn có thể điều chỉnh sau.';

  @override
  String get onboardingSexTitle => 'Giới tính của bạn là gì?';

  @override
  String get onboardingSexSubtitle =>
      'Thông tin này giúp ước tính nhu cầu năng lượng phù hợp hơn.';

  @override
  String get onboardingNameTitle => 'Bạn muốn được gọi là gì?';

  @override
  String get onboardingNameSubtitle =>
      'Tên của bạn sẽ xuất hiện trong lời chào và kế hoạch.';

  @override
  String get onboardingNameLabel => 'Tên của bạn';

  @override
  String get onboardingNameHint => 'Nhập tên';

  @override
  String get onboardingWelcomeGreeting => 'Chào mừng,';

  @override
  String get onboardingWelcomePlain => 'Chào mừng';

  @override
  String get onboardingWelcomeMessage =>
      'Hãy hoàn thiện vài thông tin để tạo kế hoạch phù hợp với bạn.';

  @override
  String get onboardingAgeTitle => 'Bạn bao nhiêu tuổi?';

  @override
  String get onboardingAgeSubtitle =>
      'Tuổi ảnh hưởng đến mức năng lượng cơ thể sử dụng.';

  @override
  String get onboardingAgeUnit => 'tuổi';

  @override
  String get onboardingHeightTitle => 'Chiều cao của bạn?';

  @override
  String get onboardingHeightSubtitle => 'Điều chỉnh để chọn số đo gần nhất.';

  @override
  String get onboardingWeightTitle => 'Cân nặng hiện tại?';

  @override
  String get onboardingWeightSubtitle =>
      'Dùng làm mốc ban đầu để theo dõi tiến trình.';

  @override
  String get onboardingTargetWeightTitle => 'Cân nặng mục tiêu?';

  @override
  String get onboardingTargetWeightSubtitle =>
      'Bạn có thể thay đổi mục tiêu bất cứ lúc nào.';

  @override
  String get onboardingActivityTitle => 'Mức độ vận động thường ngày?';

  @override
  String get onboardingActivitySubtitle =>
      'Hãy chọn mức gần nhất với lịch sinh hoạt của bạn.';

  @override
  String get onboardingDietTitle => 'Bạn có chế độ ăn đặc biệt?';

  @override
  String get onboardingDietSubtitle => 'Chọn lựa chọn phù hợp nhất với bạn.';

  @override
  String get onboardingMealsTitle => 'Bạn thường ăn mấy bữa một ngày?';

  @override
  String get onboardingMealsSubtitle =>
      'Kế hoạch sẽ chia mục tiêu calo theo số bữa này.';

  @override
  String get onboardingExerciseTitle => 'Bạn tập thể dục thường xuyên thế nào?';

  @override
  String get onboardingExerciseSubtitle => 'Tính trung bình trong một tuần.';

  @override
  String get onboardingSleepTitle => 'Bạn thường ngủ bao lâu?';

  @override
  String get onboardingSleepSubtitle =>
      'Giấc ngủ góp phần vào quá trình phục hồi.';

  @override
  String get optGoalLoseDetail => 'Giảm mỡ theo nhịp độ phù hợp';

  @override
  String get optGoalMaintain => 'Duy trì cân nặng';

  @override
  String get optGoalMaintainDetail => 'Ăn uống cân bằng mỗi ngày';

  @override
  String get optGoalGainDetail => 'Tăng cân và khối lượng lành mạnh';

  @override
  String get optRateSlow => 'Từ từ';

  @override
  String get optRateSlowDetail => 'Mức điều chỉnh nhỏ, dễ duy trì';

  @override
  String get optRateModerate => 'Ổn định';

  @override
  String get optRateModerateDetail => 'Cân bằng giữa tiến độ và thói quen';

  @override
  String get optRateFast => 'Nhanh hơn';

  @override
  String get optRateFastDetail => 'Mức điều chỉnh lớn hơn';

  @override
  String get optSexFemaleDetail => 'Dùng công thức sinh lý nữ';

  @override
  String get optSexMaleDetail => 'Dùng công thức sinh lý nam';

  @override
  String get optActSedentaryDetail => 'Ngồi nhiều, ít tập thể dục';

  @override
  String get optActLightDetail => 'Tập khoảng 1–3 ngày mỗi tuần';

  @override
  String get optActModerateDetail => 'Tập khoảng 3–5 ngày mỗi tuần';

  @override
  String get optActActiveDetail => 'Tập cường độ cao 6–7 ngày mỗi tuần';

  @override
  String get optActVeryActiveDetail => 'Công việc thể lực và thường xuyên tập';

  @override
  String get optDietNoneDetail => 'Tôi ăn đa dạng thực phẩm';

  @override
  String get optDietVegetarianDetail => 'Không ăn thịt';

  @override
  String get optDietVeganDetail => 'Không dùng sản phẩm động vật';

  @override
  String get optDietGlutenFreeDetail => 'Hạn chế lúa mì và gluten';

  @override
  String get optDietDairyFreeDetail => 'Tránh sữa và sản phẩm từ sữa';

  @override
  String get optMeals2 => '2 bữa';

  @override
  String get optMeals2Detail => 'Các bữa lớn hơn';

  @override
  String get optMeals3 => '3 bữa';

  @override
  String get optMeals3Detail => 'Sáng, trưa và tối';

  @override
  String get optMeals4 => '4 bữa';

  @override
  String get optMeals4Detail => 'Chia đều trong ngày';

  @override
  String get optMeals5 => '5 bữa trở lên';

  @override
  String get optMeals5Detail => 'Nhiều bữa nhỏ';

  @override
  String get optExNever => 'Hiếm khi';

  @override
  String get optExNeverDetail => 'Chưa có lịch tập cố định';

  @override
  String get optEx12 => '1–2 buổi';

  @override
  String get optEx12Detail => 'Thỉnh thoảng vận động';

  @override
  String get optEx34 => '3–4 buổi';

  @override
  String get optEx34Detail => 'Có lịch tập đều đặn';

  @override
  String get optEx5Plus => '5 buổi trở lên';

  @override
  String get optEx5PlusDetail => 'Tập luyện thường xuyên';

  @override
  String get optSleepLess6 => 'Dưới 6 giờ';

  @override
  String get optSleepLess6Detail => 'Thường ngủ muộn hoặc ít ngủ';

  @override
  String get optSleep67 => '6–7 giờ';

  @override
  String get optSleep67Detail => 'Thời lượng ngủ vừa phải';

  @override
  String get optSleep78 => '7–8 giờ';

  @override
  String get optSleep78Detail => 'Khoảng thời gian phổ biến';

  @override
  String get optSleep8Plus => 'Trên 8 giờ';

  @override
  String get optSleep8PlusDetail => 'Thời gian nghỉ ngơi dài hơn';

  @override
  String get planEyebrow => 'KẾ HOẠCH CỦA BẠN';

  @override
  String planReadyTitle(String name) {
    return '$name, kế hoạch đã sẵn sàng';
  }

  @override
  String planGoalPaceSubtitle(String goal, String rate) {
    return '$goal · Nhịp độ $rate';
  }

  @override
  String get planEnergyTarget => 'MỤC TIÊU NĂNG LƯỢNG';

  @override
  String get planNutritionTarget => 'MỤC TIÊU DINH DƯỠNG';

  @override
  String get planMealSplitTitle => 'Gợi ý chia bữa';

  @override
  String get morningSnack => 'Bữa phụ sáng';

  @override
  String get afternoonSnack => 'Bữa phụ chiều';

  @override
  String get planSafetyMaintenance =>
      'Mức calo mục tiêu được giữ ở mức duy trì để đảm bảo an toàn sức khỏe.';

  @override
  String planSafetyFloor(int calories) {
    return 'Mục tiêu đã được giữ ở sàn an toàn tối thiểu ($calories kcal/ngày) để tránh thiếu hụt năng lượng quá mức.';
  }

  @override
  String get planDisclaimer =>
      'Đây là mức ước tính ban đầu. Hãy điều chỉnh theo cảm nhận và hướng dẫn chuyên môn khi cần.';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String get signInSaveHint => 'Đăng nhập để lưu hồ sơ và đồng bộ nhật ký.';

  @override
  String get history => 'Lịch sử';

  @override
  String get foodDiary => 'Nhật ký món ăn';

  @override
  String foodsCount(int count) {
    return '$count món';
  }

  @override
  String get noFoodToday => 'Hôm nay chưa có món ăn nào';

  @override
  String get noFoodThisDay => 'Ngày này chưa có món ăn nào';

  @override
  String get tapPlusFirstMeal =>
      'Chạm dấu + trong Dinh dưỡng để ghi lại bữa ăn đầu tiên.';

  @override
  String get couldNotDeleteMeal =>
      'Không thể xóa món ăn. Vui lòng kiểm tra kết nối và thử lại.';

  @override
  String get chooseDiaryDate => 'Chọn ngày nhật ký';

  @override
  String openMealTooltip(String meal) {
    return 'Mở $meal';
  }

  @override
  String addMealTooltip(String meal) {
    return 'Thêm món vào $meal';
  }

  @override
  String get measurements => 'Chỉ số cơ thể';

  @override
  String get weight => 'Cân nặng';

  @override
  String get weightGoal => 'Mục tiêu cân nặng';

  @override
  String get dailyTargetAdjustsWeight =>
      'Mục tiêu hằng ngày tự điều chỉnh theo cân nặng';

  @override
  String get decreaseWeightTooltip => 'Giảm 0.1 kg';

  @override
  String get increaseWeightTooltip => 'Tăng 0.1 kg';

  @override
  String get fasting => 'Nhịn ăn';

  @override
  String get fastingPromoDesc =>
      'Quản lý lịch nhịn ăn · lên kế hoạch và theo dõi mỗi phiên.';

  @override
  String get goToFasting => 'Mở nhịn ăn';

  @override
  String get water => 'Nước';

  @override
  String waterCupSemantic(int index, int total) {
    return 'Cốc nước $index trên $total';
  }

  @override
  String get activities => 'Hoạt động';

  @override
  String get kcalBurned => 'kcal đã đốt';

  @override
  String get connect => 'Kết nối';

  @override
  String get trackStepsManually => 'Nhập số bước thủ công';

  @override
  String get healthConnectDenied => 'Chưa cấp quyền cho Health Connect.';

  @override
  String healthConnectSynced(int steps) {
    return 'Đã đồng bộ $steps bước từ Health Connect.';
  }

  @override
  String get healthConnectSetupHint =>
      'Hãy cài đặt và thiết lập Health Connect, sau đó kết nối ứng dụng như Samsung Health bên trong.';

  @override
  String get addActivity => 'Thêm hoạt động';

  @override
  String get custom => 'Tự nhập';

  @override
  String get searchActivities => 'Tìm hoạt động';

  @override
  String get addPersonalActivity => 'Thêm hoạt động cá nhân';

  @override
  String get activityName => 'Tên hoạt động';

  @override
  String get duration => 'Thời lượng';

  @override
  String get distance => 'Quãng đường';

  @override
  String get note => 'Ghi chú';

  @override
  String get howWasYourDay => 'Hôm nay của bạn thế nào?';

  @override
  String get addNote => 'Thêm ghi chú';

  @override
  String get addANote => 'Nhập ghi chú';

  @override
  String get saveNote => 'Lưu ghi chú';

  @override
  String get trackFeelings => 'Ghi lại sức khỏe & cảm xúc';

  @override
  String get mood1 => 'Không ổn lắm';

  @override
  String get mood2 => 'Bình thường';

  @override
  String get mood3 => 'Tốt';

  @override
  String get mood4 => 'Rất tốt';

  @override
  String get mood5 => 'Tuyệt vời';

  @override
  String get deleteMealTitle => 'Xóa món ăn?';

  @override
  String deleteMealConfirm(String name) {
    return 'Xóa “$name” khỏi nhật ký?';
  }

  @override
  String get cameraTitle => 'Nhận diện thức ăn';

  @override
  String get cameraNoDevice => 'Thiết bị không tìm thấy camera.';

  @override
  String get cameraPermissionDenied =>
      'YakurtLife cần quyền Camera. Hãy cấp quyền trong Cài đặt của điện thoại.';

  @override
  String get cameraOpenFailed => 'Không thể mở camera trên thiết bị này.';

  @override
  String get cameraOpening => 'Đang mở camera…';

  @override
  String get cameraNotReady =>
      'Camera chưa sẵn sàng. Hãy thử lại sau giây lát.';

  @override
  String get cameraCaptureFailed => 'Không thể chụp ảnh. Vui lòng thử lại.';

  @override
  String get cameraGalleryFailed =>
      'Không thể mở thư viện ảnh. Kiểm tra quyền truy cập trong cài đặt.';

  @override
  String get cameraEmptyConverted =>
      'Ảnh sau khi chuyển đổi bị rỗng. Hãy chụp hoặc chọn lại ảnh.';

  @override
  String get cameraUnsupportedImage =>
      'Không thể chuẩn hóa ảnh này. Hãy chọn JPEG, PNG hoặc WebP, hoặc chụp trực tiếp trong YakurtLife.';

  @override
  String get cameraFrameHint => 'Đưa món ăn vào khung rồi chạm nút chụp';

  @override
  String get cameraAiNote => 'Ảnh sẽ được gửi lên AI để ước tính dinh dưỡng';

  @override
  String get cameraGallery => 'Thư viện';

  @override
  String get cameraTips => 'Mẹo';

  @override
  String get cameraAnalyzing => 'Đang phân tích…';

  @override
  String get cameraPreparingImage => 'Đang chuẩn hóa ảnh…';

  @override
  String get cameraCalculating => 'Đang tính calo và dinh dưỡng…';

  @override
  String get upgradePro => 'Nâng cấp Pro';

  @override
  String get cameraTipsTitle => 'Mẹo để đạt kết quả tốt nhất';

  @override
  String get cameraTip1 => 'Chụp từ góc trên xuống để thấy toàn bộ món ăn';

  @override
  String get cameraTip2 => 'Đảm bảo ánh sáng đủ sáng, tránh chụp ngược sáng';

  @override
  String get cameraTip3 =>
      'Đặt một vật tham chiếu (nắp chai, bàn tay) để AI ước lượng khẩu phần';

  @override
  String get cameraTip4 => 'Mỗi ảnh nên tập trung vào một món chính';

  @override
  String get cameraTip5 => 'Tránh chụp qua kính hoặc bao bì che khuất thức ăn';

  @override
  String get cameraTip6 => 'Chụp gần hơn nếu món nhỏ để AI nhận diện rõ hơn';

  @override
  String get analysisBadge => 'KẾT QUẢ PHÂN TÍCH';

  @override
  String get editResultTooltip => 'Chỉnh sửa kết quả';

  @override
  String get mealSectionLabel => 'BỮA ĂN';

  @override
  String get nutritionInfo => 'Thông tin dinh dưỡng';

  @override
  String get resultDisclaimer =>
      'Ước tính dinh dưỡng có thể sai khác. Bạn có thể chỉnh sửa trước khi lưu.';

  @override
  String get savedToDiary => 'Đã lưu vào nhật ký';

  @override
  String get savingEllipsis => 'Đang lưu…';

  @override
  String get saveToDiary => 'Lưu vào nhật ký';

  @override
  String mealSavedToast(String name) {
    return 'Đã lưu $name vào nhật ký.';
  }

  @override
  String get shareAnalysisFooter => 'Dinh dưỡng ước tính · YakurtLife';

  @override
  String get sharePrepareFailed => 'Không thể tạo ảnh để chia sẻ.';

  @override
  String get feedbackThanks =>
      'Cảm ơn bạn, phản hồi giúp cải thiện kết quả nhận diện món ăn.';

  @override
  String get feedbackQuestion => 'Kết quả này có chính xác không?';

  @override
  String get needsCorrection => 'Cần chỉnh sửa';

  @override
  String get whatWasWrong => 'Điểm nào chưa đúng?';

  @override
  String get reasonWrongFood => 'Sai món ăn';

  @override
  String get reasonPortion => 'Khẩu phần';

  @override
  String get reasonNutrition => 'Chỉ số dinh dưỡng';

  @override
  String get feedbackSendFailed => 'Không gửi được phản hồi.';

  @override
  String get editEstimateTitle => 'Chỉnh sửa ước tính';

  @override
  String get foodNameLabel => 'Tên món';

  @override
  String get servingLabel => 'Khẩu phần';

  @override
  String get editValidationError =>
      'Kiểm tra lại tên, khẩu phần và các giá trị dinh dưỡng.';

  @override
  String get searchFoodOnline => 'Tìm món ăn trực tuyến';

  @override
  String get foodsHeading => 'Món ăn phổ biến';

  @override
  String get onlineResults => 'Kết quả trực tuyến';

  @override
  String get noFoodFound =>
      'Không tìm thấy món. Thử tên tiếng Anh hoặc nhập thủ công.';

  @override
  String get barcodeLookupTitle => 'Tra cứu mã vạch';

  @override
  String get barcodeInputLabel => 'Nhập mã vạch sản phẩm';

  @override
  String get lookupAction => 'Tra cứu';

  @override
  String get barcodeNotFound => 'Không tìm thấy sản phẩm có mã vạch này.';

  @override
  String get nutritionPer100g => 'Dinh dưỡng ước tính trên 100 g';

  @override
  String get servingRangeError => 'Nhập khẩu phần từ 1 đến 3000 g.';

  @override
  String get addToDiary => 'Thêm vào nhật ký';

  @override
  String addedToMealToast(String food, String meal) {
    return 'Đã thêm $food vào $meal';
  }

  @override
  String get voiceInputTip =>
      'Nhấn ô tìm kiếm rồi dùng micro trên bàn phím để nhập bằng giọng nói.';

  @override
  String get fastingSubtitle => 'Theo dõi khung giờ ăn và nhịn ăn của bạn';

  @override
  String get fastingActiveBadge => 'ĐANG NHỊN ĂN';

  @override
  String get fastingPlanBadge => 'KẾ HOẠCH HÔM NAY';

  @override
  String get fastedLabel => 'đã nhịn';

  @override
  String get fastingHoursLabel => 'giờ nhịn';

  @override
  String fastingWindowActive(String start, String end) {
    return 'Bắt đầu $start  ·  Dự kiến kết thúc $end';
  }

  @override
  String fastingScheduleInfo(int fast, int eat) {
    return 'Lịch $fast:$eat  ·  Nhịn $fast giờ, ăn $eat giờ';
  }

  @override
  String fastingSavedToast(String duration) {
    return 'Đã lưu phiên $duration';
  }

  @override
  String get endFasting => 'Kết thúc nhịn ăn';

  @override
  String get startFasting => 'Bắt đầu nhịn ăn';

  @override
  String get chooseFastingSchedule => 'Chọn lịch nhịn ăn';

  @override
  String get fastingExampleHint =>
      'Ví dụ 16:8 nghĩa là nhịn 16 giờ và ăn trong khung 8 giờ.';

  @override
  String get fastingHistoryEmpty => 'Các phiên đã hoàn thành sẽ hiện ở đây.';

  @override
  String get fastingTipTitle => 'Bắt đầu nhẹ nhàng';

  @override
  String get fastingTipBody =>
      'Chọn khung giờ phù hợp với lịch sinh hoạt của bạn. Có thể dừng bất cứ lúc nào nếu thấy không khỏe.';

  @override
  String get chooseDate => 'Chọn ngày';

  @override
  String get activeDaysLabel => 'Ngày hoạt động';

  @override
  String activeDaysCount(int count) {
    return '$count ngày';
  }

  @override
  String get greenDaysLabel => 'Ngày đạt mục tiêu';

  @override
  String get shareSuccess => 'Chia sẻ thành tựu';

  @override
  String get noMealsRecordedDay => 'Chưa có món ăn nào trong ngày này.';

  @override
  String get viewDayDetails => 'Xem chi tiết ngày';

  @override
  String get noMealsForSlot => 'Chưa ghi món ăn cho bữa này.';

  @override
  String get trackNow => 'Ghi món ngay';

  @override
  String get addMore => 'Thêm món';

  @override
  String get shareToApps => 'Chia sẻ lên Locket / ứng dụng';

  @override
  String get activityCaloriesBurned => 'Calo đốt từ vận động';

  @override
  String get remainingCalories => 'Calo còn lại';

  @override
  String get noNutritionDataDay => 'Chưa có dữ liệu dinh dưỡng cho ngày này.';

  @override
  String get noFoodLoggedYet => 'Chưa ghi món ăn.';

  @override
  String get editServing => 'Sửa định lượng';

  @override
  String get editServingHint =>
      'Chỉnh lượng ăn; calo và dinh dưỡng sẽ được tính lại tương ứng.';

  @override
  String get approximateWeight => 'Khối lượng ước tính';

  @override
  String get amount => 'Số lượng';

  @override
  String get unit => 'Đơn vị';

  @override
  String get servingSaveFailed =>
      'Không thể lưu thay đổi định lượng. Hãy kiểm tra kết nối rồi thử lại.';

  @override
  String get unitEggs => 'Quả trứng';

  @override
  String get unitPieces => 'Quả/miếng';

  @override
  String get unitCup => 'Cốc';

  @override
  String get unitTbsp => 'Muỗng canh';

  @override
  String get unitTsp => 'Muỗng cà phê';

  @override
  String get streakAndDiamonds => 'Chuỗi lửa & kim cương';

  @override
  String get yourNextMilestone => 'Mốc tiếp theo';

  @override
  String get thisWeek => 'Tuần này';

  @override
  String get todaysDiamondChests => 'Rương kim cương hôm nay';

  @override
  String get chestsHint =>
      'Ghi bữa sáng, trưa hoặc tối để mở rương. Nhấn nhận để lưu kim cương vào tài khoản.';

  @override
  String get chestClaimedToast => 'Đã nhận 5 kim cương!';

  @override
  String get streakShop => 'Cửa hàng chuỗi lửa';

  @override
  String get shieldAddedToast => 'Đã thêm khiên bảo vệ vào kho.';

  @override
  String get shieldLimitToast => 'Bạn có thể giữ tối đa 2 khiên.';

  @override
  String get shieldNeedDiamondsToast => 'Bạn cần 60 kim cương để đổi khiên.';

  @override
  String get rewardsSyncNote =>
      'Phần thưởng được đồng bộ với tài khoản. Khiên bảo vệ một ngày bị lỡ và tự động được sử dụng.';

  @override
  String get chestMorningTitle => 'Rương năng lượng buổi sáng';

  @override
  String get chestMorningSub => 'Ghi bữa sáng để mở.';

  @override
  String get chestMiddayTitle => 'Rương cân bằng buổi trưa';

  @override
  String get chestMiddaySub => 'Ghi bữa trưa hoặc bữa phụ để mở.';

  @override
  String get chestEveningTitle => 'Rương năng lượng buổi tối';

  @override
  String get chestEveningSub => 'Ghi bữa tối để mở.';

  @override
  String get dayStreak => 'ngày giữ lửa';

  @override
  String get loggedTodayTitle => 'Bạn đã ghi món hôm nay — tiếp tục nhé!';

  @override
  String get trackFoodStreakTitle => 'Ghi một món ăn để giữ chuỗi lửa nhé!';

  @override
  String get loggedTodaySub => 'Quay lại ngày mai để nối thêm một ngày.';

  @override
  String get trackFoodStreakSub =>
      'Chỉ cần ghi một món mỗi ngày để duy trì chuỗi.';

  @override
  String get longestStreak => 'Chuỗi dài nhất';

  @override
  String milestoneDays(int target) {
    return 'Mốc $target ngày';
  }

  @override
  String reachTargetEarn(int target, int reward) {
    return 'Đạt $target ngày để nhận $reward kim cương';
  }

  @override
  String get claimed5Diamonds => 'Đã nhận · 5 kim cương';

  @override
  String get claim5Diamonds => 'Nhận 5 kim cương';

  @override
  String get collected => 'Đã thu thập';

  @override
  String get locked => 'Đang khóa';

  @override
  String get streakShield => 'Khiên giữ lửa';

  @override
  String get streakShieldDesc =>
      'Bảo vệ chuỗi lửa nếu bạn lỡ ghi món một ngày.';

  @override
  String get owned => 'Đang có';

  @override
  String get getAction => 'Đổi';

  @override
  String get accountAndGoals => 'Tài khoản & mục tiêu';

  @override
  String get settings => 'Cài đặt';

  @override
  String get weightProgress => 'Tiến độ cân nặng';

  @override
  String get addFirstWeight => 'Thêm cân nặng đầu tiên để theo dõi tiến độ';

  @override
  String get entries => 'lần ghi';

  @override
  String get previous => 'Lần trước';

  @override
  String get weightSavedDevice => 'Cân nặng được lưu trên thiết bị này.';

  @override
  String get dailyGoal => 'Mục tiêu hàng ngày';

  @override
  String get nutritionGoals => 'Mục tiêu dinh dưỡng';

  @override
  String get overview => 'Tổng quan';

  @override
  String get aboutYakurtLife => 'Về YakurtLife';

  @override
  String get yourNutritionCompanion => 'Theo dõi dinh dưỡng của bạn';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get signOutOnDevice => 'Đăng xuất khỏi thiết bị này';

  @override
  String get updateWeight => 'Cập nhật cân nặng';

  @override
  String get calorieGoal => 'Mục tiêu calo';

  @override
  String get dailyCalories => 'Calo mỗi ngày';

  @override
  String get signOutQuestion => 'Đăng xuất?';

  @override
  String get signOutReenterHint =>
      'Bạn có thể đăng nhập lại bằng Google bất cứ lúc nào.';

  @override
  String get stay => 'Ở lại';

  @override
  String get adminCenter => 'Trung tâm quản trị';

  @override
  String get adminCenterSubtitle =>
      'Quản lý người dùng và xem số liệu sản phẩm';

  @override
  String get buddyTitle => 'Cùng bạn bè tạo động lực';

  @override
  String get buddySubtitle => 'Mời bạn cùng theo dõi mục tiêu';

  @override
  String get inviteCopied => 'Đã sao chép lời mời';

  @override
  String get invite => 'Mời';

  @override
  String get inviteShareMessage =>
      'Cùng theo dõi dinh dưỡng với mình trên YakurtLife nhé!';

  @override
  String get yakurtLifeAccount => 'Tài khoản YakurtLife';

  @override
  String get googleConnected => 'Google đã kết nối';

  @override
  String get energy => 'Năng lượng';

  @override
  String get foodsLogged => 'Món đã lưu';

  @override
  String get kcalToday => 'Kcal hôm nay';

  @override
  String get settingsAccount => 'Tài khoản';

  @override
  String get settingsMyGoals => 'Mục tiêu của tôi';

  @override
  String get settingsDiaryWater => 'Nhật ký & nước';

  @override
  String get settingsReminders => 'Nhắc nhở';

  @override
  String get settingsUnits => 'Đơn vị';

  @override
  String get settingsFoodCountry => 'Quốc gia công thức';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsAppearance => 'Giao diện';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get settingsHelpFaq => 'Trợ giúp & FAQ';

  @override
  String get needHelp => 'Cần trợ giúp?';

  @override
  String get contactSupport => 'Liên hệ hỗ trợ qua support@yakurtlife.com.';

  @override
  String get friendlyCompanion => 'Người bạn đồng hành dinh dưỡng của bạn.';

  @override
  String get userId => 'Mã người dùng';

  @override
  String get emailAddress => 'Địa chỉ email';

  @override
  String get subscription => 'Gói đăng ký';

  @override
  String get manageProPlan => 'Quản lý gói YakurtLife Pro của bạn';

  @override
  String get resetSubtitle => 'Xóa dữ liệu đã ghi và bắt đầu lại';

  @override
  String get logOut => 'Đăng xuất';

  @override
  String get logOutSubtitle => 'Đăng xuất khỏi tài khoản trên thiết bị này';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountSubtitle =>
      'Xóa vĩnh viễn tài khoản và toàn bộ dữ liệu';

  @override
  String get resetAccountTitle => 'Đặt lại dữ liệu tài khoản?';

  @override
  String get resetAccountMessage =>
      'Thao tác này xóa hồ sơ, nhật ký bữa ăn, lịch sử cân nặng, phần thưởng và lượt quét. Tài khoản và gói Pro vẫn được giữ.';

  @override
  String get deleteAccountTitle => 'Xóa tài khoản của bạn?';

  @override
  String get deleteAccountMessage =>
      'Thao tác này xóa vĩnh viễn tài khoản và toàn bộ dữ liệu.';

  @override
  String get uploadProfilePhoto => 'Tải ảnh đại diện lên';

  @override
  String get firstName => 'Tên';

  @override
  String get lastName => 'Họ';

  @override
  String get city => 'Thành phố';

  @override
  String get sex => 'Giới tính';

  @override
  String get female => 'Nữ';

  @override
  String get male => 'Nam';

  @override
  String get preferNotToSay => 'Không muốn tiết lộ';

  @override
  String get dietaryPreference => 'Chế độ ăn';

  @override
  String get noPreference => 'Không hạn chế';

  @override
  String get vegetarian => 'Ăn chay';

  @override
  String get vegan => 'Thuần chay';

  @override
  String get glutenFree => 'Không gluten';

  @override
  String get dairyFree => 'Không sữa';

  @override
  String get dateOfBirth => 'Ngày sinh';

  @override
  String get notSet => 'Chưa chọn';

  @override
  String get height => 'Chiều cao';

  @override
  String get loseWeight => 'Giảm cân';

  @override
  String get eatHealthier => 'Ăn uống lành mạnh';

  @override
  String get gainWeight => 'Tăng cân';

  @override
  String get buildMuscle => 'Tăng cơ';

  @override
  String get startingWeight => 'Cân nặng ban đầu';

  @override
  String get goalWeight => 'Cân nặng mục tiêu';

  @override
  String get activityLevel => 'Mức độ hoạt động';

  @override
  String get sedentary => 'Ít vận động';

  @override
  String get light => 'Vận động nhẹ';

  @override
  String get moderate => 'Vừa phải';

  @override
  String get active => 'Năng động';

  @override
  String get veryActive => 'Rất năng động';

  @override
  String get weeklyGoal => 'Mục tiêu mỗi tuần';

  @override
  String get slowAndSteady => 'Từ từ và ổn định';

  @override
  String get balanced => 'Cân bằng';

  @override
  String get ambitious => 'Nhanh hơn';

  @override
  String get stepsLabel => 'Số bước';

  @override
  String get dailyCalorieGoal => 'Mục tiêu calo hàng ngày';

  @override
  String get waterGoal => 'Mục tiêu nước';

  @override
  String get waterGoalSub => 'Thay đổi mục tiêu uống nước mỗi ngày';

  @override
  String get diarySub => 'Lịch sử bữa ăn và tổng dinh dưỡng ngày';

  @override
  String get waterGoalMl => 'Mục tiêu nước (ml)';

  @override
  String get waterGoalOz => 'Mục tiêu nước (fl oz)';

  @override
  String get remindersEnabled => 'Bật nhắc nhở';

  @override
  String get remindersMealsHint => 'Chọn bữa ăn bạn muốn được nhắc';

  @override
  String get reminderSchedule => 'Lịch nhắc nhở';

  @override
  String get reminderNotEnabled =>
      'Lịch thông báo cục bộ chưa được bật trong phiên bản này.';

  @override
  String get unitsMetric => 'Hệ mét · kg, cm, ml';

  @override
  String get unitsImperial => 'Hệ Anh · lb, in, fl oz';

  @override
  String get chooseRecipeCountry =>
      'Chọn quốc gia dùng làm nguồn công thức trong mục Khám phá.';

  @override
  String get completeProfileFirst => 'Hãy hoàn tất hồ sơ trước.';

  @override
  String get profileSaved => 'Đã lưu hồ sơ.';

  @override
  String get welcomeToRecipes => 'Chào mừng đến với công thức!';

  @override
  String get recipesIntro1 =>
      'Biến việc nấu ăn thành một hành trình thú vị và bổ ích.';

  @override
  String get recipesIntro2 =>
      'Hãy trả lời vài câu hỏi ngắn về thói quen và sở thích nấu ăn của bạn.';

  @override
  String get showMeRecipes => 'Xem công thức';

  @override
  String get cookingLevelQuestion => 'Trình độ nấu ăn của bạn?';

  @override
  String get cookingTimeQuestion => 'Bạn có bao nhiêu thời gian?';

  @override
  String get foodPrefQuestion => 'Bạn thích loại món ăn nào?';

  @override
  String get canChangePrefsAnytime =>
      'Bạn có thể thay đổi lựa chọn này bất cứ lúc nào.';

  @override
  String get wizardBeginner => 'Mới bắt đầu';

  @override
  String get wizardBeginnerSub => 'Tôi đang học những điều cơ bản';

  @override
  String get wizardHomeCook => 'Nấu ăn gia đình';

  @override
  String get wizardHomeCookSub => 'Tôi nấu các món quen thuộc';

  @override
  String get wizardConfident => 'Tự tin nấu ăn';

  @override
  String get wizardConfidentSub => 'Tôi thích thử kỹ thuật mới';

  @override
  String get wizardUnder20 => 'Dưới 20 phút';

  @override
  String get wizardUnder20Sub => 'Công thức nhanh';

  @override
  String get wizardUnder45 => 'Dưới 45 phút';

  @override
  String get wizardUnder45Sub => 'Có thể nấu lâu hơn';

  @override
  String get wizardAnyTime => 'Không giới hạn thời gian';

  @override
  String get wizardAnyTimeSub => 'Không giới hạn thời gian';

  @override
  String get wizardShowAllSub => 'Hiển thị mọi công thức';

  @override
  String get wizardPlantForwardSub => 'Ưu tiên món nhiều thực vật';

  @override
  String get wizardPlantBasedSub => 'Công thức thuần thực vật';

  @override
  String get filterRecipes => 'Lọc công thức';

  @override
  String get filterMetadataNote =>
      'Bộ lọc dựa trên tên món, danh mục và nguyên liệu sẵn có.';

  @override
  String seeRecipesCount(int count) {
    return 'Xem $count công thức';
  }

  @override
  String get groceryList => 'Danh sách mua sắm';

  @override
  String get clearAll => 'Xóa tất cả';

  @override
  String get emptyGroceryHint =>
      'Thêm nguyên liệu từ công thức để xem chúng ở đây.';

  @override
  String itemsCheckedCount(int checked, int total) {
    return 'Đã chọn $checked/$total món';
  }

  @override
  String get removeItem => 'Xóa món';

  @override
  String get finishShopping => 'Hoàn tất mua sắm · xóa món đã chọn';

  @override
  String get searchRecipesHint => 'Tìm công thức trên khắp thế giới';

  @override
  String get findRecipesFromPhoto => 'Tìm món từ ảnh nguyên liệu';

  @override
  String get discover => 'Khám phá';

  @override
  String get myFavorites => 'Món yêu thích';

  @override
  String get popularCategories => 'Danh mục phổ biến';

  @override
  String get exploreByCountry => 'Khám phá theo quốc gia';

  @override
  String recipeDatabaseLabel(String country) {
    return 'Nguồn công thức: $country';
  }

  @override
  String recipesFromCountry(String country) {
    return 'Công thức từ $country';
  }

  @override
  String get searchResults => 'Kết quả tìm kiếm';

  @override
  String get noFavoriteRecipes => 'Bạn chưa lưu món yêu thích nào.';

  @override
  String get noRecipesFound => 'Không tìm thấy công thức.';

  @override
  String get themealdbFooter =>
      'Dữ liệu công thức từ TheMealDB · không phải món nào cũng có thông tin dinh dưỡng.';

  @override
  String get recipeCatalogError =>
      'Không kết nối được danh sách món ăn. Hãy kiểm tra Internet.';

  @override
  String get recipeLoadError => 'Không tải được công thức. Hãy thử lại.';

  @override
  String get recipeCategoryError => 'Không tải được danh mục này. Hãy thử lại.';

  @override
  String get recipeSearchError => 'Tìm kiếm trực tuyến hiện không khả dụng.';

  @override
  String get recipeDetailsUnavailable =>
      'Chi tiết công thức hiện không khả dụng.';

  @override
  String get translatingRecipe => 'Đang dịch công thức…';

  @override
  String get translationUnavailable =>
      'Chưa dịch được; đang hiển thị nội dung gốc.';

  @override
  String get ingredients => 'Nguyên liệu';

  @override
  String get cookingSteps => 'Các bước nấu';

  @override
  String get sourceLabel => 'Nguồn';

  @override
  String get addIngredientsToBasket => 'Thêm nguyên liệu vào giỏ';

  @override
  String get addIngredientsToGrocery =>
      'Thêm nguyên liệu vào danh sách mua sắm';

  @override
  String get ingredientsAddedToast =>
      'Đã thêm nguyên liệu vào danh sách mua sắm.';

  @override
  String get recipeDetailsAction => 'Chi tiết món ăn';

  @override
  String get addFavoriteTooltip => 'Yêu thích';

  @override
  String get removeFavoriteTooltip => 'Bỏ yêu thích';

  @override
  String get themealdbDetailNote =>
      'Hướng dẫn từ TheMealDB. Thông tin dinh dưỡng có thể chưa có.';

  @override
  String get takePhoto => 'Chụp ảnh';

  @override
  String get chooseFromGallery => 'Chọn từ thư viện';

  @override
  String get recipesFromIngredients => 'Món ăn từ nguyên liệu của bạn';

  @override
  String get iCanSee => 'Nhận diện được';

  @override
  String get aiRecipeDisclaimer =>
      'Dinh dưỡng do AI ước tính. Hãy kiểm tra nguyên liệu và cách nấu trước khi thực hiện.';

  @override
  String get filterGroupPrep => 'Cách chuẩn bị';

  @override
  String get filterGroupDiets => 'Chế độ ăn';

  @override
  String get filterGroupOther => 'Khác';

  @override
  String get catChicken => 'Món gà';

  @override
  String get catSeafood => 'Hải sản';

  @override
  String get catSnack => 'Ăn nhẹ';

  @override
  String get catDessert => 'Tráng miệng';

  @override
  String get catSalad => 'Salad';

  @override
  String get catShake => 'Sinh tố';

  @override
  String get catSoup => 'Súp';

  @override
  String get catSmoothie => 'Sinh tố';

  @override
  String get prepQuick => 'Chuẩn bị nhanh';

  @override
  String get prepOnTheGo => 'Mang đi';

  @override
  String get prepFewIngredients => 'Ít nguyên liệu';

  @override
  String get prepBaking => 'Nướng';

  @override
  String get prepCasserole => 'Đút lò';

  @override
  String get prepEasy => 'Dễ làm';

  @override
  String get prepBasic => 'Cơ bản';

  @override
  String get dietLowCarb => 'Ít tinh bột';

  @override
  String get dietLowFat => 'Ít chất béo';

  @override
  String get dietHighProtein => 'Nhiều đạm';

  @override
  String get dietHighFiber => 'Nhiều chất xơ';

  @override
  String get dietCleanEating => 'Ăn lành mạnh';

  @override
  String get dietKetogenic => 'Keto';

  @override
  String get dietPescatarian => 'Ăn chay có cá';

  @override
  String get dietSugarFree => 'Không đường';

  @override
  String get dietLactoseFree => 'Không lactose';

  @override
  String get dietGlutenFree => 'Không gluten';

  @override
  String get dietDetox => 'Thanh lọc';

  @override
  String get ingVegetables => 'Rau củ';

  @override
  String get ingFruits => 'Trái cây';

  @override
  String get ingMeat => 'Thịt';

  @override
  String get ingFish => 'Cá';

  @override
  String get ingSweet => 'Đồ ngọt';

  @override
  String get otherChristmas => 'Giáng sinh';

  @override
  String get countryAmerican => 'Mỹ';

  @override
  String get countryBritish => 'Anh';

  @override
  String get countryCanadian => 'Canada';

  @override
  String get countryChinese => 'Trung Quốc';

  @override
  String get countryCroatian => 'Croatia';

  @override
  String get countryDutch => 'Hà Lan';

  @override
  String get countryEgyptian => 'Ai Cập';

  @override
  String get countryFilipino => 'Philippines';

  @override
  String get countryFrench => 'Pháp';

  @override
  String get countryGreek => 'Hy Lạp';

  @override
  String get countryIndian => 'Ấn Độ';

  @override
  String get countryIrish => 'Ireland';

  @override
  String get countryItalian => 'Ý';

  @override
  String get countryJamaican => 'Jamaica';

  @override
  String get countryJapanese => 'Nhật Bản';

  @override
  String get countryKenyan => 'Kenya';

  @override
  String get countryMalaysian => 'Malaysia';

  @override
  String get countryMexican => 'Mexico';

  @override
  String get countryMoroccan => 'Maroc';

  @override
  String get countryPolish => 'Ba Lan';

  @override
  String get countryPortuguese => 'Bồ Đào Nha';

  @override
  String get countryRussian => 'Nga';

  @override
  String get countrySpanish => 'Tây Ban Nha';

  @override
  String get countryThai => 'Thái Lan';

  @override
  String get countryTunisian => 'Tunisia';

  @override
  String get countryTurkish => 'Thổ Nhĩ Kỳ';

  @override
  String get countryUkrainian => 'Ukraine';

  @override
  String get countryVietnamese => 'Việt Nam';

  @override
  String get yakurtLifePro => 'YakurtLife Pro';

  @override
  String get proHeroTitle => 'Thêm động lực cho mục tiêu của bạn';

  @override
  String get proHeroSubtitle =>
      'Theo dõi dinh dưỡng nhẹ nhàng, thoải mái phát triển thói quen.';

  @override
  String get monthlyPlan => 'Gói hàng tháng';

  @override
  String get cancelAnytime => 'Có thể hủy bất cứ lúc nào';

  @override
  String get perMonth => '/ tháng';

  @override
  String get targetPriceNote =>
      'Giá dự kiến. Google Play sẽ hiển thị giá theo khu vực khi thanh toán được cấu hình.';

  @override
  String get proFeatureScansTitle => '30 lượt phân tích món ăn mỗi ngày';

  @override
  String proFeatureScansSub(int count) {
    return 'Gói miễn phí gồm $count lượt mỗi ngày.';
  }

  @override
  String get proFeatureRecipesTitle => 'Công thức theo ngôn ngữ của bạn';

  @override
  String get proFeatureRecipesSub =>
      'Xem bản dịch và hướng dẫn dinh dưỡng cùng nhau.';

  @override
  String get proFeatureRestoreTitle => 'Khôi phục trên thiết bị khác';

  @override
  String get proFeatureRestoreSub => 'Gói Pro gắn với tài khoản YakurtLife.';

  @override
  String get proIsActive => 'Gói Pro đang hoạt động';

  @override
  String get subscriptionVerified => 'Đã xác minh đăng ký';

  @override
  String proAccessThrough(String date) {
    return 'Có quyền Pro đến $date';
  }

  @override
  String get playBillingUnavailable =>
      'Google Play Billing chưa khả dụng trên thiết bị này.';

  @override
  String get playSubUnavailable =>
      'Gói đăng ký chưa khả dụng. Cần tạo trong Play Console và cài app từ kênh kiểm thử của Play.';

  @override
  String get restorePurchases => 'Khôi phục giao dịch';

  @override
  String get playBillingFooter =>
      'Google Play thu phí hằng tháng. Giá hiển thị tại bước thanh toán là giá áp dụng. Quản lý hoặc hủy trong mục đăng ký của Google Play.';

  @override
  String get playCouldNotStart => 'Google Play chưa thể bắt đầu thanh toán.';

  @override
  String get playPending => 'Đang chờ Google Play xác nhận thanh toán.';

  @override
  String get proActivated => 'YakurtLife Pro đã được kích hoạt.';

  @override
  String get purchaseFailed => 'Thanh toán chưa thành công.';

  @override
  String get adminUnavailable => 'Tài khoản này chưa được cấp quyền quản trị.';

  @override
  String get adminNoPermissions => 'Tài khoản chưa có quyền quản trị nào.';

  @override
  String get adminAiFeedback => 'Feedback AI';

  @override
  String get adminUsers => 'Người dùng';

  @override
  String get adminAudit => 'Nhật ký';

  @override
  String get adminLast30Days => '30 ngày gần nhất';

  @override
  String get adminTotalUsers => 'Tổng người dùng';

  @override
  String get adminNewUsers => 'Người dùng mới';

  @override
  String get adminAiScans => 'Lượt phân tích AI';

  @override
  String get adminScansToday => 'Lượt hôm nay';

  @override
  String get adminFeedbackResponses => 'Lượt feedback';

  @override
  String get adminAccuracyFeedback => 'Đánh giá chính xác';

  @override
  String get adminProSubscribers => 'Thuê bao Pro';

  @override
  String get adminProConversion => 'Tỷ lệ lên Pro';

  @override
  String get adminAggregatedNote =>
      'Số liệu được tổng hợp; nhật ký ăn và cân nặng cá nhân không hiển thị ở đây.';

  @override
  String get adminResponses => 'Phản hồi';

  @override
  String get adminMarkedAccurate => 'Đánh giá đúng';

  @override
  String get adminReportedIssue => 'Lý do báo sai';

  @override
  String get adminNoIssues => 'Chưa có báo cáo lỗi trong giai đoạn này.';

  @override
  String get adminAggregateFeedbackNote =>
      'Chỉ hiển thị feedback tổng hợp; không lộ người dùng hay món ăn cá nhân.';

  @override
  String get adminDisableAccount => 'Khóa tài khoản';

  @override
  String get adminEnableAccount => 'Mở khóa tài khoản';

  @override
  String get adminSearchHint => 'Tìm tên hoặc email';

  @override
  String get adminLoadError => 'Không tải được dữ liệu quản trị.';

  @override
  String get shareFreshStart => 'Khởi đầu mới, từng bữa ăn lành mạnh.';

  @override
  String get shareTrackedWith => 'Ghi nhận cùng YakurtLife';

  @override
  String get shareCelebrateHeading => 'Một ngày đáng ăn mừng';

  @override
  String shareSuccessSub(String date, int activeDays) {
    return '$date · $activeDays ngày hoạt động';
  }

  @override
  String shareSuccessFooter(int meals, int greenDays, String weightChange) {
    return '$meals bữa · $greenDays ngày đạt mục tiêu · $weightChange kg · YakurtLife';
  }

  @override
  String get shareMyProgress => 'Tiến trình YakurtLife của tôi';

  @override
  String get shareDefaultQuote =>
      'Một ngày ngon lành bắt đầu từ những lựa chọn nhỏ';

  @override
  String shareKcalGoal(int goal) {
    return 'kcal / mục tiêu $goal kcal';
  }

  @override
  String shareAboveGoal(int diff) {
    return 'Vượt $diff kcal';
  }

  @override
  String shareToGoal(int diff) {
    return 'Còn $diff kcal đến mục tiêu';
  }

  @override
  String get shareTodaysPlate => 'BỮA ĂN HÔM NAY';

  @override
  String get syncPendingBadge => 'Chưa đồng bộ';

  @override
  String get syncFailedBadge => 'Lỗi đồng bộ';

  @override
  String syncBannerPending(int count) {
    return '$count thay đổi chưa đồng bộ';
  }

  @override
  String get syncBannerSyncing => 'Đang đồng bộ dữ liệu...';

  @override
  String syncBannerFailed(int count) {
    return '$count mục đồng bộ thất bại';
  }

  @override
  String get syncBannerPausedAuth => 'Đăng nhập lại để tiếp tục đồng bộ';

  @override
  String get syncNowAction => 'Đồng bộ ngay';

  @override
  String get syncReviewAction => 'Xem';

  @override
  String get syncFailedSheetTitle => 'Các mục đồng bộ thất bại';

  @override
  String get syncDiscardAction => 'Loại bỏ';

  @override
  String get syncFailedItemHint =>
      'Máy chủ từ chối mục này. Bạn có thể thử lại hoặc loại bỏ.';

  @override
  String get barcodeScannerTitle => 'Quét mã vạch';

  @override
  String get barcodeScannerHint =>
      'Đưa camera vào mã vạch trên bao bì thực phẩm';

  @override
  String get barcodeEnterManually => 'Nhập mã thủ công';

  @override
  String get barcodeToggleFlash => 'Bật/tắt đèn flash';

  @override
  String get barcodeCameraDenied =>
      'Cần quyền camera để quét mã vạch. Bạn vẫn có thể nhập mã thủ công.';

  @override
  String get barcodeCameraPermanentlyDenied =>
      'Quyền camera đã bị từ chối vĩnh viễn. Mở Cài đặt để bật lại hoặc nhập mã vạch thủ công.';

  @override
  String get openSettingsAction => 'Mở Cài đặt';

  @override
  String get barcodeMissingNutrition =>
      'Đã tìm thấy sản phẩm nhưng thiếu dữ liệu dinh dưỡng trên OpenFoodFacts. Bạn có thể tự nhập thông tin thật.';

  @override
  String barcodeNotFoundManualHint(String code) {
    return 'Không tìm thấy sản phẩm cho mã $code. Bạn có thể nhập món ăn thủ công.';
  }

  @override
  String get enterFoodManually => 'Nhập món ăn thủ công';

  @override
  String get manualFoodTitle => 'Thêm món ăn thủ công';

  @override
  String nutritionPerServing(String serving) {
    return 'Trên 1 khẩu phần ($serving)';
  }

  @override
  String get nutritionUnitPer100g => 'Theo 100 g';

  @override
  String get nutritionUnitPerServing => 'Theo khẩu phần';

  @override
  String get servingsCountLabel => 'Số khẩu phần';

  @override
  String get nutritionMissingValue => 'Không có dữ liệu';

  @override
  String get reminderPermissionDenied =>
      'Quyền thông báo đang tắt. Hãy cấp quyền để nhận nhắc nhở bữa ăn hằng ngày.';

  @override
  String get reminderPermissionPermanentlyDenied =>
      'Quyền thông báo đã bị chặn trong cài đặt hệ thống. Mở Cài đặt để cho phép nhắc nhở.';

  @override
  String get reminderActiveSummary =>
      'Đã lên lịch nhắc bữa ăn hằng ngày (thời gian gửi gần đúng để tiết kiệm pin).';

  @override
  String get reminderChannelName => 'Nhắc bữa ăn';

  @override
  String get reminderChannelDesc =>
      'Nhắc nhở hằng ngày ghi nhật ký bữa ăn trên YakurtLife';

  @override
  String get reminderBreakfastTitle => 'Đến giờ ghi bữa sáng';

  @override
  String get reminderBreakfastBody =>
      'Ghi lại bữa sáng trên YakurtLife để giữ mục tiêu dinh dưỡng hôm nay.';

  @override
  String get reminderLunchTitle => 'Đến giờ ghi bữa trưa';

  @override
  String get reminderLunchBody =>
      'Đừng quên ghi lại bữa trưa trên YakurtLife nhé.';

  @override
  String get reminderDinnerTitle => 'Đến giờ ghi bữa tối';

  @override
  String get reminderDinnerBody =>
      'Ghi lại bữa tối trên YakurtLife để hoàn tất nhật ký hôm nay.';

  @override
  String reminderTimeLabel(String time) {
    return 'Hằng ngày lúc $time';
  }

  @override
  String get voiceListening => 'Đang nghe… hãy nói tên món ăn';

  @override
  String get voiceStopAction => 'Dừng';

  @override
  String get voiceUnavailable =>
      'Thiết bị chưa hỗ trợ tìm kiếm bằng giọng nói cho ngôn ngữ này.';

  @override
  String get voiceMicDenied =>
      'Cần quyền micro để tìm kiếm món ăn bằng giọng nói.';

  @override
  String get voiceMicPermanentlyDenied =>
      'Quyền micro đã bị từ chối vĩnh viễn. Mở Cài đặt để bật tìm bằng giọng nói.';

  @override
  String get voiceTimeout =>
      'Không nhận được giọng nói. Hãy thử nói rõ và gần micro hơn.';

  @override
  String get voiceError =>
      'Nhận diện giọng nói gặp lỗi giữa chừng. Vui lòng thử lại.';

  @override
  String get chartsProgressTitle => 'Biểu đồ tiến trình';

  @override
  String get chartRange7Days => '7 ngày';

  @override
  String get chartRange30Days => '30 ngày';

  @override
  String get chartWeightTrendTitle => 'Xu hướng cân nặng';

  @override
  String get chartWeightEmptyTitle => 'Chưa đủ dữ liệu cân nặng có ngày';

  @override
  String get chartWeightEmptyBody =>
      'Ghi ít nhất 2 lần cân có ngày để xem biểu đồ. Bản ghi cũ không có ngày không được vẽ.';

  @override
  String chartWeightSemantics(int count, String latest) {
    return 'Biểu đồ xu hướng cân nặng gồm $count mốc có ngày, gần nhất $latest kg.';
  }

  @override
  String get chartCaloriesTitle => 'Calo & nhóm chất';

  @override
  String chartGoalLineLabel(String kcal) {
    return 'Mục tiêu: $kcal kcal';
  }

  @override
  String get chartCaloriesEmptyTitle =>
      'Chưa có dữ liệu dinh dưỡng trong giai đoạn này';

  @override
  String get chartCaloriesEmptyBody =>
      'Hãy ghi bữa ăn để xem biểu đồ calo hằng ngày và tỷ lệ macro tại đây.';

  @override
  String chartCaloriesSemantics(int days, String avg, String goal) {
    return 'Biểu đồ calo $days ngày gần nhất. Trung bình $avg kcal mỗi ngày có ghi so với mục tiêu $goal kcal.';
  }

  @override
  String get chartMacrosBreakdown => 'Macro trung bình (ngày có ghi)';

  @override
  String chartTargetWeightLabel(String weight) {
    return 'Mục tiêu: $weight kg';
  }

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingSexAgeTitle => 'Giới tính & tuổi';

  @override
  String get onboardingSexAgeSubtitle =>
      'Chỉ dùng để tính mục tiêu calo an toàn mỗi ngày.';

  @override
  String get onboardingHeightWeightTitle => 'Chiều cao & cân nặng hiện tại';

  @override
  String get onboardingHeightWeightSubtitle =>
      'Dùng để ước tính nhu cầu năng lượng. Bạn có thể đổi bất cứ lúc nào trong Cài đặt.';

  @override
  String get onboardingPaceSectionTitle => 'Tốc độ mỗi tuần';

  @override
  String get onboardingNameSkipHint =>
      'Không bắt buộc — bạn có thể bỏ qua hoặc đổi sau trong Cài đặt.';

  @override
  String get tryWithoutSignIn => 'Dùng thử không cần đăng nhập';

  @override
  String get guestModeBadge => 'Chế độ Khách';

  @override
  String get guestDefaultName => 'Khách';

  @override
  String get guestLocalOnlyTitle => 'Chỉ lưu trên thiết bị này';

  @override
  String get guestLocalOnlyNotice =>
      'Dữ liệu chế độ Khách chỉ lưu trên máy này và sẽ mất nếu bạn gỡ ứng dụng. Đăng nhập Google bất cứ lúc nào để sao lưu.';

  @override
  String get guestBannerCompact =>
      'Chế độ Khách · Dữ liệu chỉ lưu trên máy này';

  @override
  String get guestSignInToBackup => 'Đăng nhập để sao lưu';

  @override
  String get guestSignInAction => 'Đăng nhập với Google';

  @override
  String guestFeatureRequiresAccountTitle(String feature) {
    return 'Đăng nhập để dùng $feature';
  }

  @override
  String get guestFeatureRequiresAccountBody =>
      'Tính năng này cần tài khoản YakurtLife. Đăng nhập Google để mở khóa và sao lưu nhật ký hiện có của bạn.';

  @override
  String get guestFeatureAiScan => 'Quét ảnh món ăn bằng AI';

  @override
  String get guestFeatureRewards => 'Chuỗi thưởng & Kim cương';

  @override
  String get guestFeaturePro => 'YakurtLife Pro';

  @override
  String get guestFeatureRecipePhoto => 'Gợi ý công thức AI từ ảnh';

  @override
  String get guestMergedServerProfileKept =>
      'Đã đăng nhập! Hồ sơ sẵn có của tài khoản được giữ nguyên thay cho hồ sơ Khách. Bạn có thể chỉnh trong Cài đặt.';

  @override
  String get guestMergedSuccess =>
      'Đã đăng nhập! Dữ liệu Khách đã được gộp vào tài khoản và đưa vào hàng đợi đồng bộ.';

  @override
  String get guestMergeFailed =>
      'Chưa thể gộp dữ liệu Khách lúc này. Dữ liệu Khách trên máy vẫn được giữ nguyên an toàn.';

  @override
  String get guestOpenProfileSettings => 'Mở Cài đặt';

  @override
  String get guestClearDataTitle => 'Xóa dữ liệu Khách';

  @override
  String get guestClearDataSubtitle =>
      'Xóa toàn bộ nhật ký chế độ Khách trên thiết bị này';

  @override
  String get guestClearDataMessage =>
      'Toàn bộ bữa ăn, cân nặng, nước uống và hoạt động lưu ở chế độ Khách trên thiết bị này sẽ bị xóa vĩnh viễn.';
}
