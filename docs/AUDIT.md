# Báo cáo Audit Toàn diện — YakurtLife (`calo_ai`)

## Tổng quan kỹ thuật (Bước 0)

| Thông số | Giá trị thực tế |
|---|---|
| Tên app / package | **YakurtLife** · Dart package `calo_ai` (`1.0.0+1`) · Android `applicationId = "com.example.calo_ai"` · iOS `com.example.caloAi` |
| Mục đích | Ứng dụng theo dõi dinh dưỡng, quét món ăn bằng AI, công thức nấu ăn, nhịn ăn gián đoạn, nước/bước chân/cân nặng, chuỗi thưởng (gamification), gói Pro và Admin Center |
| Flutter / Dart | **Flutter 3.38.6** (stable) · **Dart 3.10.7** · Constraint `sdk: '>=3.2.0 <4.0.0'` ([pubspec.yaml](../pubspec.yaml#L6-L7)) |
| State management | `provider ^6.1.2` với 3 `ChangeNotifier`: [AppProvider](../lib/providers/app_provider.dart), [LifestyleProvider](../lib/providers/lifestyle_provider.dart), [LanguageProvider](../lib/providers/language_provider.dart) |
| Routing | Imperative `Navigator.push` / `pushReplacement` / `pushAndRemoveUntil` + `MaterialPageRoute` (không có named routes / `go_router` / deep linking) |
| Backend / API | FastAPI + PostgreSQL (host mặc định dev `http://10.0.2.2:8000` qua `--dart-define=API_BASE_URL`, prod Render `caloai-api.onrender.com`), TheMealDB (công thức), OpenFoodFacts (tìm món & mã vạch), Android ML Kit on-device translate ([MainActivity.kt](../android/app/src/main/kotlin/com/example/calo_ai/MainActivity.kt)) |
| Local storage | `flutter_secure_storage` (access/refresh JWT), `shared_preferences` (bữa ăn dạng JSON list, toàn bộ dữ liệu lifestyle, cache TheMealDB & bản dịch, hồ sơ user) |
| `flutter analyze` | **Thất bại — 168 issues** (0 error, **4 warning**, **164 info**): 62 `curly_braces_in_flow_control_structures`, 36 `deprecated_member_use` (28 `withOpacity`, 6 `RadioListTile.groupValue/onChanged`, 2 `DropdownButtonFormField.value`), 35 `prefer_const_constructors`, **23 `use_build_context_synchronously`**, 3 `unused_element`, 1 `unused_field`, 8 lint nhỏ khác |
| `flutter test` | **3/3 test pass** — nhưng toàn project chỉ có duy nhất 1 file [user_profile_calorie_test.dart](../test/user_profile_calorie_test.dart) (chỉ test hàm tính TDEE & macro, 0 widget test, 0 integration test) |

---

## 1. Tóm tắt điều hành

YakurtLife đang ở giai đoạn **late-MVP / pre-beta trên Android**, ước lượng hoàn thiện khoảng **62% tổng thể** (riêng Android core flow ~70%, iOS ~30%). Điểm mạnh là phạm vi tính năng rộng và thực chất: luồng Google Sign-In → JWT xoay vòng → quét ảnh AI → chỉnh sửa/lưu nhật ký → feedback chất lượng AI → chuỗi thưởng/rương kim cương → Admin Center phân quyền đã nối API thật, đồng thời có tích hợp ML Kit dịch công thức on-device và Google Play Billing (subscriptions v2) trên Android.

Tuy nhiên, dự án đang vướng nhiều lỗi nghiêm trọng về **ổn định runtime, kiến trúc và chuẩn bị phát hành**: tồn tại bug layout crash (`Expanded` lồng `Expanded` ở [today_screen.dart](../lib/screens/today_screen.dart#L157-L194)), màn hình `FastingScreen` đẩy vào route không có `Scaffold` gây màn hình đen lỗi text, thiếu `SafeArea` ở 2 tab chính (`TodayScreen`, `RecipesScreen`), rò rỉ 10+ `TextEditingController`, race condition khi refresh token xoay vòng, và toàn bộ dữ liệu lifestyle (nước, bước, nhịn ăn, cân nặng, yêu thích) mới chỉ nằm cục bộ trong `SharedPreferences`. Về phát hành, app vẫn giữ `com.example.calo_ai`, ký bản release bằng `debug` key, commit sẵn `google-services.json`, chưa cấu hình iOS Google Sign-In/IAP/HealthKit, Dark mode bị khóa cứng sang Light, và ngôn ngữ bị trộn Anh–Việt rải rác dù khai báo hỗ trợ 7 ngôn ngữ.

---

## 2. Bảng điểm (thang 10)

| Hạng mục | Điểm | Nhận xét ngắn |
|---|---:|---|
| **Tiến độ** | **6.5 / 10** | Luồng chính Android (onboarding → login → scan AI → nhật ký → Pro/Admin) đã nối API; nhưng Reminder là mock, Barcode chỉ nhập tay, Voice là stub, Lifestyle chưa sync server, iOS chưa hoàn thiện |
| **Kiến trúc & Code** | **4.5 / 10** | God-files 1.000–1.964 dòng (`recipes_screen.dart`, `today_screen.dart`, `onboarding_flow.dart`), UI gọi trực tiếp `http.get`/`ApiClient`, 0 test cho UI/service/provider, dead code & memory leak controller |
| **UI (Giao diện)** | **5.5 / 10** | Có nền tảng `AppTheme`/`AppPalette` Material 3, nhưng rải rác màu hardcode (đặc biệt `CameraScreen`, `SubscriptionScreen`, `RewardsScreen`), font `Inter` 876KB không dùng, trộn `sans-serif-rounded` Android-only, khóa Dark mode |
| **UX (Trải nghiệm)** | **4.8 / 10** | Onboarding 15 bước dài không thể skip/khách, lỗi kỹ thuật (`adb reverse`, Render Free) lộ thẳng cho user, ngôn ngữ trộn Anh–Việt, 0 `Semantics`, ép `textScaler` trần `1.25`, thiếu skeleton/pull-to-refresh ở Today |
| **Hiệu ứng & Animation** | **4.0 / 10** | Chỉ có vài animation rời rạc (`_PlanResult` đếm số, `ResultScreen` đếm calo, `AnimatedContainer` ở onboarding); `CalorieRing`/`MacroBar` có animation nhưng là dead code; thiếu Hero, chuyển tab mượt, micro-interaction |
| **Hiệu năng** | **4.5 / 10** | `IndexedStack` mount toàn bộ 4 tab ngay lúc mở app, `SliverList.list` render eager toàn bộ recipe kèm `Image.network` không cache/resize, `File.existsSync()` trong `build()`, `SharedPreferences` phình không giới hạn, `fl_chart` & `Inter` dư thừa |
| **Tương thích thiết bị** | **4.2 / 10** | Thiếu `SafeArea` ở Today/Recipes, khóa portrait, `FastingScreen` vỡ layout, iOS thiếu `GIDClientID`/IAP/crash `Permission.activityRecognition`, Web crash `Platform.isAndroid`, RTL (Arabic) vỡ ở canvas & padding |
| **Sẵn sàng phát hành** | **3.0 / 10** | `applicationId` còn `com.example.calo_ai`, release ký bằng debug key, không flavor dev/prod, không crash reporting/analytics, splash screen mặc định trống, không Privacy Policy trong app |

---

## Phân tích chi tiết 8 hạng mục

### A. Tiến độ hiện tại & Ma trận màn hình

| Màn hình / Tính năng | File chính | Trạng thái | Ghi chú thực tế |
|---|---|---|---|
| Welcome & Đăng nhập tài khoản cũ | [welcome_screen.dart](../lib/screens/welcome_screen.dart) | Làm dở | Chạy được Google Sign-In, nhưng logo còn ghi `CALOAI`, 100% hardcode tiếng Việt |
| Onboarding 15 bước | [onboarding_flow.dart](../lib/screens/onboarding/onboarding_flow.dart) | Làm dở | Nối `saveProfile`, nhưng 100% tiếng Việt, không try/catch khi lưu bước cuối, TDEE không chặn mức sàn an toàn |
| Today (Nhật ký tổng quan) | [today_screen.dart](../lib/screens/today_screen.dart) | Làm dở | Bug `Expanded` lồng nhau, thiếu `SafeArea`, trộn Anh–Việt, hoạt động/nước/bước/cân nặng chỉ lưu local |
| Track Food (Tìm kiếm / Barcode / Voice) | [track_food_screen.dart](../lib/screens/track_food_screen.dart) | Làm dở / Mock | Tìm OpenFoodFacts chạy thật; **Barcode chỉ mở ô nhập số tay** (không quét camera); **Voice/Text chỉ hiện SnackBar hướng dẫn bấm mic bàn phím** |
| Quét món ăn AI (Camera) | [camera_screen.dart](../lib/screens/camera_screen.dart) | Hoàn chỉnh (Android) | Đã nén JPEG, gửi API, xử lý 429; nhưng thiếu flash/focus, lệch theme (dùng màu tối + tím cũ), ảnh lưu vào temp dir dễ bị OS xóa |
| Kết quả AI + Sửa + Feedback + Share | [result_screen.dart](../lib/screens/result_screen.dart) | Hoàn chỉnh | Nối `logMeal`, `submitFoodAnalysisFeedback`, `ShareCardService`; còn hardcode tiếng Việt & SnackBar bị bottom sheet che |
| Chi tiết ngày & Chi tiết dinh dưỡng | [day_summary_screen.dart](../lib/screens/day_summary_screen.dart), [nutrition_screens.dart](../lib/screens/nutrition_screens.dart) | Làm dở | Sửa định lượng bữa ăn chạy thật; nhưng `DaySummaryScreen` gọi `existsSync()` trong `build()`, sai tỷ lệ chia calo giữa 2 màn (25/35/30/10 vs 30/40/25/5) |
| Công thức nấu ăn & Giỏ mua sắm | [recipes_screen.dart](../lib/screens/recipes_screen.dart) | Làm dở | Nối TheMealDB, ML Kit dịch on-device, AI gợi ý từ ảnh nguyên liệu; nhưng bộ lọc Diet/Prep/Ingredient gần như vô tác dụng với `filter.php`, calo ước lượng theo từ khóa giả định |
| Nhịn ăn gián đoạn (Fasting) | [fasting_screen.dart](../lib/screens/fasting_screen.dart) | Làm dở (lỗi nặng) | Không có `Scaffold`/`AppBar`, chọn chip lịch tự động bắt đầu nhịn luôn, giờ ăn hardcode `12:00 – 20:00`, chỉ lưu local |
| Chuỗi lửa & Rương kim cương | [rewards_screen.dart](../lib/screens/rewards_screen.dart) | Hoàn chỉnh | Nối API thật (`/api/v1/me/rewards`, claim chest, mua khiên); nhưng im lặng khi lỗi mạng, nhãn mốc hardcode `[3, 7, 14]` |
| Hồ sơ & Cài đặt | [profile_screen.dart](../lib/screens/profile_screen.dart), [settings_screen.dart](../lib/screens/settings_screen.dart) | Làm dở / Mock | **Reminders chỉ lưu flag, không tạo thông báo** (tự ghi *"Notification scheduling is not enabled"*); Help & FAQ / About là stub; nút Diary trong Settings chỉ `Navigator.pop` |
| YakurtLife Pro (Subscription) | [subscription_screen.dart](../lib/screens/subscription_screen.dart) | Làm dở (Android-only) | Android Google Play Billing v2 đã nối verify backend; **iOS StoreKit chưa làm** |
| Admin Center | [admin_center_screen.dart](../lib/screens/admin_center_screen.dart) | Hoàn chỉnh | Phân quyền 4 tab (Overview, AI feedback, Users, Audit) hoạt động với API thật |
| History Screen (Lịch tháng) | [history_screen.dart](../lib/screens/history_screen.dart) | **Dead code** | Có file hoàn chỉnh nhưng **không có bất kỳ màn hình nào điều hướng tới** |

- **Luồng chính end-to-end**: Trên Android (khi cấu hình đủ `--dart-define` và backend chạy), luồng `Welcome → Onboarding → Google Sign-In → Today → Track/Camera → Result → Lưu nhật ký → Rewards` đi được từ đầu tới cuối, nhưng vấp lỗi ngay khi rẽ sang `Fasting`, `Barcode`, `Voice`, `Reminders`, chế độ offline, hoặc dùng ngôn ngữ khác ngoài tiếng Việt/Anh.
- **Tính năng còn thiếu so với app nutrition chuẩn (MyFitnessPal / Yazio / Cal AI)**: Quét mã vạch bằng camera thật, tạo món ăn tự chế / bữa ăn yêu thích (custom food/meal templates), biểu đồ tiến độ cân nặng & calo theo tuần/tháng (đã cài `fl_chart` nhưng chưa vẽ biểu đồ nào!), đồng bộ server cho nước/cân nặng/hoạt động/nhịn ăn, nhắc nhở local notification thật, chế độ dùng thử không bắt đăng nhập ngay, chính sách bảo mật & điều khoản trong app.

### B. Chất lượng code, Bảo mật & Test
- **Kiến trúc**: Cấu trúc `models / providers / screens / services / theme / widgets` gọn ở cấp thư mục nhưng ranh giới lớp bị phá vỡ: [track_food_screen.dart](../lib/screens/track_food_screen.dart#L119) gọi thẳng `http.get` tới OpenFoodFacts; `ResultScreen`, `RecipesScreen`, `ProfileScreen`, `SettingsScreen`, `SubscriptionScreen`, `AdminCenterScreen` tự `new ApiClient()` và `new RecipeService()` trực tiếp trong Widget State.
- **God-files**: Top 5 file UI chiếm hơn 6.200 dòng: [recipes_screen.dart](../lib/screens/recipes_screen.dart) (1.964 dòng), [today_screen.dart](../lib/screens/today_screen.dart) (1.226 dòng), [onboarding_flow.dart](../lib/screens/onboarding/onboarding_flow.dart) (1.105 dòng), [settings_screen.dart](../lib/screens/settings_screen.dart) (980 dòng), [nutrition_screens.dart](../lib/screens/nutrition_screens.dart) (770 dòng).
- **Bảo mật**:
  - Tốt: JWT access/refresh lưu trong `FlutterSecureStorage`; API key AI (Groq/Gemini) giữ ở backend; Android đặt `android:usesCleartextTraffic="false"` ([AndroidManifest.xml](../android/app/src/main/AndroidManifest.xml#L22)).
  - Rủi ro: [google-services.json](../android/app/google-services.json) đã commit trực tiếp vào Git; `_baseUrl` mặc định là HTTP `http://10.0.2.2:8000` (nếu build quên `--dart-define` sẽ vỡ ngay trên máy thật vì `usesCleartextTraffic="false"`); ảnh đại diện nhúng base64 trực tiếp trong JSON profile (tối đa 150KB nhị phân ≈ 200KB chuỗi) lưu vào `SharedPreferences` không mã hóa cùng email/thông tin cá nhân.
- **Chưa đủ dữ liệu để đánh giá sâu**: Độ phủ test phía backend (`backend/tests`), cấu hình CORS/rate-limit/JWT secret thực tế trên Render production, và cấu hình Play Console/PubSub. Cần chạy `pytest` trong `backend/` và kiểm tra biến môi trường trên Render.

### C. UI, UX, Animation, Hiệu năng, Tương thích & Phát hành
*(Chi tiết từng lỗi và vị trí file/dòng được tổng hợp đầy đủ trong Mục 3 bên dưới.)*

- **Chưa đủ dữ liệu để đo định lượng**:
  - Kích thước APK/AAB release thực tế (chưa chạy `flutter build apk --analyze-size` do nguyên tắc không build sửa đổi artifact khi chưa yêu cầu).
  - Profiling FPS / jank thực tế trên máy Android RAM thấp (cần DevTools Performance trên thiết bị thật).
  - Khả năng build iOS trên macOS / Xcode (môi trường hiện tại là Windows, không có `ios/Podfile`).

---

## 3. Danh sách vấn đề chi tiết

### Mức độ: Nghiêm trọng

1. **`Expanded` lồng bên trong `Expanded` gây lỗi Flutter `ParentDataWidget`**
   - **Vị trí**: [today_screen.dart](../lib/screens/today_screen.dart#L157-L161), [today_screen.dart](../lib/screens/today_screen.dart#L194-L198), [today_screen.dart](../lib/screens/today_screen.dart#L1081)
   - **Mô tả**: `Row` bọc `_CalorieStat` trong `Expanded`, nhưng bên trong `_CalorieStat.build` lại trả về thêm một `Expanded`. Trong debug mode sẽ nổ assertion `Incorrect use of ParentDataWidget`.
   - **Khắc phục**: Bỏ `Expanded` bên trong `_CalorieStat.build` (trả về `Column` trực tiếp), giữ `Expanded` tại nơi gọi trong `Row`.

2. **`FastingScreen` không có `Scaffold` / `AppBar` / `SafeArea` khi điều hướng tới**
   - **Vị trí**: [fasting_screen.dart](../lib/screens/fasting_screen.dart#L37), [today_screen.dart](../lib/screens/today_screen.dart#L347-L350)
   - **Mô tả**: `TodayScreen` mở `FastingScreen` bằng `MaterialPageRoute`, nhưng `FastingScreen` trả về thẳng `CustomScrollView` không có `Scaffold`/`Material` → nền đen, text gạch vàng lỗi style, không có nút Back, nội dung chui dưới status bar. Ngoài ra nhấn `ChoiceChip` ([fasting_screen.dart](../lib/screens/fasting_screen.dart#L126)) gọi thẳng `startFast(hours: h)` khiến chọn khung giờ bị tự động khởi chạy timer.
   - **Khắc phục**: Bọc `FastingScreen` trong `Scaffold(appBar: AppBar(...), body: ...)`, tách hàm `setFastGoalHours(int h)` khỏi `startFast()`, và tính động khung giờ ăn thay vì hardcode `12:00 – 20:00`.

3. **Thiếu `SafeArea` trên 2 tab chính `TodayScreen` và `RecipesScreen`**
   - **Vị trí**: [today_screen.dart](../lib/screens/today_screen.dart#L50-L56), [recipes_screen.dart](../lib/screens/recipes_screen.dart#L636-L647)
   - **Mô tả**: `main.dart` đặt `statusBarColor: Colors.transparent`, nhưng `TodayScreen` và `RecipesScreen._catalog` dùng `CustomScrollView` trực tiếp không có `SafeArea` hay `SliverAppBar` → tiêu đề "Hôm nay", streak, kim cương, nút lịch và tiêu đề "Công thức" đè trực tiếp lên thanh trạng thái / tai thỏ.
   - **Khắc phục**: Bọc nội dung bằng `SafeArea(bottom: false, child: ...)` hoặc dùng `SliverAppBar` / `SliverSafeArea`.

4. **Race condition khi refresh rotating JWT token**
   - **Vị trí**: [api_client.dart](../lib/services/api_client.dart#L508-L543), [app_provider.dart](../lib/providers/app_provider.dart#L204-L207)
   - **Mô tả**: `ApiClient` không là singleton và `_refreshAccessToken()` không có khóa đồng bộ (single-flight lock). Khi khởi động app hoặc đổi tab, `refreshMealsFromBackend()`, `refreshRewards()`, `_AdminCenterEntry`, `SubscriptionScreen` gọi song song khi access token hết hạn → nhiều request cùng gửi 1 rotating refresh token → token bị thu hồi hoặc đăng xuất bất ngờ.
   - **Khắc phục**: Chuyển `ApiClient` thành singleton dùng chung 1 `http.Client`, lưu `Future<bool>? _refreshInFlight` để mọi request 401 đồng thời chờ chung 1 lần refresh.

5. **Cấu hình phát hành Android/iOS chưa sẵn sàng sản xuất**
   - **Vị trí**: [build.gradle.kts](../android/app/build.gradle.kts#L10-L40), [project.pbxproj](../ios/Runner.xcodeproj/project.pbxproj#L375), [Info.plist](../ios/Runner/Info.plist), [subscription_screen.dart](../lib/screens/subscription_screen.dart#L63-L115), [health_connect_service.dart](../lib/services/health_connect_service.dart#L10)
   - **Mô tả**:
     - Android vẫn dùng `applicationId = "com.example.calo_ai"` và ký `release` bằng `debug` key.
     - iOS vẫn dùng `com.example.caloAi`, thiếu `GIDClientID`/`CFBundleURLTypes` cho `google_sign_in`, thiếu `Podfile`, `UISupportedInterfaceOrientations~ipad` chỉ có Portrait (vi phạm guideline iPad multitasking nếu không bật `UIRequiresFullScreen`), khai báo `NSMicrophoneUsageDescription` cho "quay video" dù app không quay video.
     - `SubscriptionScreen` chỉ chạy Android (`Platform.isAndroid` + `GooglePlayPurchaseParam`), iOS hoàn toàn không mua được Pro và Web sẽ crash `UnsupportedError` (thiếu `!kIsWeb`).
     - `HealthConnectService` gọi `Permission.activityRecognition.request()` vô điều kiện → crash trên iOS vì thiếu `NSMotionUsageDescription`.
   - **Khắc phục**: Chốt package ID chính thức, thiết lập `key.properties` + release signing + flavor `dev`/`prod`; tách triển khai Billing/Health theo nền tảng (`Platform.isAndroid` / `Platform.isIOS` có guard `!kIsWeb`); hoàn thiện cấu hình iOS trước khi submit App Store.

6. **Rò rỉ thông báo lỗi debug (`adb reverse`, Render Free) ra giao diện người dùng**
   - **Vị trí**: [api_client.dart](../lib/services/api_client.dart#L516-L523), [welcome_screen.dart](../lib/screens/welcome_screen.dart#L173-L174), [result_screen.dart](../lib/screens/result_screen.dart#L415)
   - **Mô tả**: Khi timeout hoặc mất mạng, app ném message chứa URL nội bộ (`http://10.0.2.2:8000`), hướng dẫn chạy `adb reverse tcp:8000 tcp:8000`, nhắc "Render Free", và các màn hình hiển thị thẳng `$error` ra SnackBar/Dialog.
   - **Khắc phục**: Tạo lớp `ApiException(code, userMessage, debugMessage)` dịch theo ngôn ngữ app, chỉ log chi tiết kỹ thuật trong `kDebugMode` hoặc Crashlytics/Sentry.

7. **Tính TDEE trong Onboarding không có mức sàn an toàn**
   - **Vị trí**: [user_profile.dart](../lib/models/user_profile.dart#L130-L166) vs [lifestyle_provider.dart](../lib/providers/lifestyle_provider.dart#L420-L442)
   - **Mô tả**: `UserProfile.calculateTDEE` không clamp giá trị tối thiểu (nữ 45kg, 50 tuổi, ít vận động, giảm cân nhanh → ra ~422 kcal/ngày, nguy hiểm sức khỏe), trong khi `LifestyleProvider` lặp lại công thức nhưng có `.clamp(1200, 6000)`. Ngoài ra Onboarding không bọc `try/catch` quanh `AuthService().saveProfile(profile)` ([onboarding_flow.dart](../lib/screens/onboarding/onboarding_flow.dart#L408)) nên lỗi mạng ở bước 15 làm treo/mất công trả lời 14 bước trước.
   - **Khắc phục**: Gom về 1 nguồn tính duy nhất trong `UserProfile.calculateTDEE` với mức sàn an toàn (tối thiểu 1200 kcal nữ / 1500 kcal nam) và bọc `try/catch` + nút thử lại ở bước cuối Onboarding.

8. **Lỗi `BuildContext` qua async gap (23 cảnh báo analyzer) và rò rỉ bộ nhớ 10+ `TextEditingController`**
   - **Vị trí**:
     - Async gap: [settings_screen.dart](../lib/screens/settings_screen.dart#L499-L876) (14 chỗ), [recipes_screen.dart](../lib/screens/recipes_screen.dart#L1448-L1463) (4 chỗ), [onboarding_flow.dart](../lib/screens/onboarding/onboarding_flow.dart#L360-L414) (3 chỗ), [profile_screen.dart](../lib/screens/profile_screen.dart#L314), [welcome_screen.dart](../lib/screens/welcome_screen.dart#L158).
     - Không `dispose()` controller: [today_screen.dart](../lib/screens/today_screen.dart#L554) (`_editSteps`), [today_screen.dart](../lib/screens/today_screen.dart#L626) (`_editWeightGoal`), [today_screen.dart](../lib/screens/today_screen.dart#L783) (`_addCustomActivity`), [today_screen.dart](../lib/screens/today_screen.dart#L809-L811) (`_recordActivity`), [today_screen.dart](../lib/screens/today_screen.dart#L867) (`_editNote`), [profile_screen.dart](../lib/screens/profile_screen.dart#L160) (`_addWeight`), [settings_screen.dart](../lib/screens/settings_screen.dart#L791) (`_editWaterGoal`); thêm `RecipeService._client` ([recipe_service.dart](../lib/services/recipe_service.dart#L12)) không bao giờ gọi `.close()`.
   - **Khắc phục**: Đọc `Provider`/`ScaffoldMessenger`/`Navigator` trước khi `await` hoặc kiểm tra `context.mounted` ngay trước mỗi lần dùng; luôn `.dispose()` mọi `TextEditingController` sau `await showDialog`/`showModalBottomSheet`.

9. **Ảnh bữa ăn lưu vào thư mục tạm (`getTemporaryDirectory`) dễ bị OS xóa mất**
   - **Vị trí**: [camera_screen.dart](../lib/screens/camera_screen.dart#L366-L368), [result_screen.dart](../lib/screens/result_screen.dart#L403)
   - **Mô tả**: `CameraScreen` nén ảnh vào temp dir rồi truyền đường dẫn đó lưu vào `MealEntry.imagePath`. Khi Android/iOS dọn cache, toàn bộ ảnh thumbnail nhật ký biến mất. Ngược lại, `ShareCardService` ([share_card_service.dart](../lib/services/share_card_service.dart#L220-L223)) tạo file PNG chia sẻ liên tục trong temp dir nhưng không bao giờ xóa file cũ.
   - **Khắc phục**: Khi user xác nhận lưu bữa ăn, sao chép ảnh đã nén (resize ~800px) sang `getApplicationDocumentsDirectory()/meals/` và xóa khi `deleteMeal`.

---

### Mức độ: Trung bình

10. **Dữ liệu Lifestyle không đồng bộ backend & offline meal không có hàng đợi sync**
    - **Vị trí**: [lifestyle_provider.dart](../lib/providers/lifestyle_provider.dart), [app_provider.dart](../lib/providers/app_provider.dart#L215-L220), [app_provider.dart](../lib/providers/app_provider.dart#L321-L323)
    - **Mô tả**: Nước, bước, nhịn ăn, tâm trạng, hoạt động, yêu thích, giỏ mua sắm và cân nặng (dù README ghi có `/api/v1/me/weight`) chỉ lưu ở `SharedPreferences` local — đổi máy hoặc đăng xuất (`clearForSignOut`) là mất sạch. Món thêm thủ công lúc offline chỉ có `mealId == null` và không bao giờ được đẩy lên server khi có mạng lại.
    - **Khắc phục**: Nối endpoint `/api/v1/me/weight` (kèm timestamp) và bổ sung pending sync queue cho offline mutations; hiển thị badge "chưa đồng bộ" cho user.

11. **Phình `SharedPreferences` vô hạn và lưu trữ bữa ăn không phù hợp quy mô**
    - **Vị trí**: [recipe_service.dart](../lib/services/recipe_service.dart#L56), [recipe_service.dart](../lib/services/recipe_service.dart#L160), [recipe_service.dart](../lib/services/recipe_service.dart#L257), [storage_service.dart](../lib/services/storage_service.dart#L80-L111), [settings_screen.dart](../lib/screens/settings_screen.dart#L726)
    - **Mô tả**: Mọi URL TheMealDB, từng tiêu đề/bài công thức dịch, toàn bộ danh sách bữa ăn và ảnh avatar base64 (200KB) đều nhét vào `SharedPreferences` không có cơ chế eviction/LRU. Trên Android, toàn bộ XML `SharedPreferences` nạp vào RAM lúc mở app, gây chậm khởi động và tăng nguy cơ OOM.
    - **Khắc phục**: Chuyển cache công thức/bản dịch và nhật ký bữa ăn sang SQLite (`sqflite`/`drift`) hoặc file cache có giới hạn dung lượng/TTL; lưu avatar lên object storage thay vì chuỗi base64 trong JSON profile.

12. **Khởi động nặng do `IndexedStack` mount cả 4 tab & `Settings` gọi mạng thừa**
    - **Vị trí**: [main_screen.dart](../lib/screens/main_screen.dart#L17-L28), [settings_screen.dart](../lib/screens/settings_screen.dart#L148-L178), [profile_screen.dart](../lib/screens/profile_screen.dart#L403-L414)
    - **Mô tả**: `MainScreen` dùng `IndexedStack` nên ngay khi vào app, `RecipesScreen` lập tức gọi TheMealDB + dịch tiêu đề, `ProScreen` gọi API subscription + Google Play Billing, `ProfileScreen` gọi `/admin-capabilities`. Trong `ProfileScreen._AccountCard`, hai `FutureBuilder` lồng nhau tạo future mới mỗi lần rebuild và decode base64 ngay trong `build()`. Trong `_SettingsDetailScreen._load()`, mở bất kỳ mục nào (kể cả Language/About) cũng gọi `areas()` và `loadProfile()`.
    - **Khắc phục**: Lazy-init tab khi được chọn lần đầu; chỉ tải dữ liệu đúng mục đang mở trong Settings; cache `UserProfile` & `ImageProvider` ở state/provider thay vì tạo future trong `build()`.

13. **Hiệu năng danh sách, ảnh và I/O đồng bộ trên UI thread**
    - **Vị trí**: [recipes_screen.dart](../lib/screens/recipes_screen.dart#L647-L856), [recipes_screen.dart](../lib/screens/recipes_screen.dart#L932), [meal_card.dart](../lib/widgets/meal_card.dart#L114), [day_summary_screen.dart](../lib/screens/day_summary_screen.dart#L73), [day_summary_screen.dart](../lib/screens/day_summary_screen.dart#L157), [app_provider.dart](../lib/providers/app_provider.dart#L171-L188)
    - **Mô tả**:
      - `RecipesScreen` dùng `SliverList.list` + vòng `for` dựng toàn bộ card thay vì `SliverList.builder`; `Image.network` không có disk cache (`cached_network_image`) và không truyền `cacheWidth`/`cacheHeight`.
      - `MealCard` dùng `Image.file` không có `cacheWidth`/`cacheHeight` (giải mã ảnh gốc vài MB cho ô 58×58).
      - `DaySummaryScreen` gọi `File(photoPath).existsSync()` đồng bộ ngay trong `build()`.
      - `AppProvider.todayMeals` lọc và sort lại toàn bộ `_meals` mỗi lần gọi các getter `todayCalories`, `todayProtein`, `todayCarbs`, `todayFat`.
      - `ApiClient._send` ([api_client.dart](../lib/services/api_client.dart#L486-L501)) dùng `http.get`/`http.post` top-level mở/đóng kết nối TCP/TLS mới mỗi request.
    - **Khắc phục**: Chuyển sang `SliverList.builder`, đặt `cacheWidth: (w * dpr).round()` cho ảnh local/mạng, bỏ `existsSync()` khỏi `build()` (dùng `errorBuilder`), memoize tổng dinh dưỡng trong ngày, tái sử dụng `http.Client`.

14. **Đa ngôn ngữ nửa vời, trộn Anh–Việt và chưa hỗ trợ RTL đúng chuẩn**
    - **Vị trí**: [welcome_screen.dart](../lib/screens/welcome_screen.dart), [onboarding_flow.dart](../lib/screens/onboarding/onboarding_flow.dart), [camera_screen.dart](../lib/screens/camera_screen.dart), [result_screen.dart](../lib/screens/result_screen.dart), [today_screen.dart](../lib/screens/today_screen.dart#L343-L900), [track_food_screen.dart](../lib/screens/track_food_screen.dart#L272-L384), [history_screen.dart](../lib/screens/history_screen.dart#L78-L232), [share_card_service.dart](../lib/services/share_card_service.dart#L62-L258), [pubspec.yaml](../pubspec.yaml#L51)
    - **Mô tả**: `pubspec.yaml` bật `generate: true` nhưng không có file `.arb` mà dùng map thủ công 1.801 dòng trong [app_text.dart](../lib/services/app_text.dart). Nhiều màn hình cốt lõi (Welcome, Onboarding, Camera, Fasting, MealCard, một nửa Result/Today/TrackFood) bỏ qua `context.tr` và hardcode tiếng Việt hoặc tiếng Anh. Hỗ trợ tiếng Ả Rập (`ar`) nhưng không dùng `EdgeInsetsDirectional` và `ShareCardService` hardcode `TextDirection.ltr`. `DateTime` ở `SubscriptionScreen` ([subscription_screen.dart](../lib/screens/subscription_screen.dart#L351-L352)) in raw ISO string thay vì `DateFormat`.
    - **Khắc phục**: Chuyển sang `flutter_localizations` + file `.arb` chuẩn (sinh code tự động an toàn key), loại bỏ toàn bộ chuỗi hardcode, chuẩn hóa định dạng ngày/số bằng `intl`, kiểm tra layout RTL với `EdgeInsetsDirectional`.

15. **UI thiếu nhất quán, font `Inter` bị bỏ phí và Dark mode bị vô hiệu hóa**
    - **Vị trí**: [main.dart](../lib/main.dart#L77), [app_theme.dart](../lib/theme/app_theme.dart#L149-L185), [pubspec.yaml](../pubspec.yaml#L52-L56), [camera_screen.dart](../lib/screens/camera_screen.dart#L127-L255), [subscription_screen.dart](../lib/screens/subscription_screen.dart#L201-L366), [rewards_screen.dart](../lib/screens/rewards_screen.dart#L196-L229), [today_screen.dart](../lib/screens/today_screen.dart#L317)
    - **Mô tả**:
      - `AppTheme.dark` đã viết sẵn nhưng `main.dart` khóa cứng `themeMode: ThemeMode.light`, không có nút chọn giao diện trong Settings; nhiều màn (`SubscriptionScreen`, `RewardsScreen`, `HistoryScreen`, nút `+` đen ở `TodayScreen`) hardcode màu sáng nên bật dark mode sẽ vỡ tương phản.
      - Đóng gói file font [Inter-Variable.ttf](../assets/fonts/Inter-Variable.ttf) nặng **876 KB** nhưng `AppTheme` lại set `fontFamily: 'sans-serif-rounded'` (alias chỉ có trên Android, fallback không đồng nhất trên iOS/Web/Windows).
      - `CameraScreen` dùng bảng màu cũ (vàng chanh `#D5EA8A` + tím `#5B3FD8`) lệch hoàn toàn với brand xanh ngọc `#00A987` của Light theme.
      - Thương hiệu chưa thống nhất: `WelcomeScreen` vẫn in `CALOAI` ([welcome_screen.dart](../lib/screens/welcome_screen.dart#L49)), `web/manifest.json` giữ màu mặc định `#0175C2`.
    - **Khắc phục**: Dùng chính `Inter` làm `fontFamily` mặc định trong `AppTheme` (khai báo đủ weight hoặc static subset để giảm dung lượng), loại bỏ màu hardcode/alias cũ (`AppTheme.accent`...), đồng bộ brand `YakurtLife`, bổ sung chọn Light/Dark/System trong Settings.

16. **Tính năng giả/chưa hoàn thiện gây hụt hẫng cho người dùng**
    - **Vị trí**: [track_food_screen.dart](../lib/screens/track_food_screen.dart#L151-L198), [track_food_screen.dart](../lib/screens/track_food_screen.dart#L303-L309), [settings_screen.dart](../lib/screens/settings_screen.dart#L447-L482), [recipes_screen.dart](../lib/screens/recipes_screen.dart#L1037-L1230)
    - **Mô tả**: Nút "Mã vạch" không mở camera mà bắt gõ tay; nút "Giọng nói/Văn bản" chỉ hiện SnackBar; mục "Nhắc nhở" bật tắt không có tác dụng; bộ lọc công thức (Keto, Vegan, Gluten Free...) chạy trên dữ liệu tóm tắt từ `filter.php` (vốn không có danh sách nguyên liệu) nên lọc sai; calo công thức là số bịa theo từ khóa (`300/450/550/600/700`).
    - **Khắc phục**: Gắn scanner thật (`mobile_scanner`) cho Barcode, cài `flutter_local_notifications` cho Reminders (hoặc ẩn mục chưa làm trước khi ra mắt), gắn nhãn rõ hoặc bỏ bộ lọc không đủ metadata từ TheMealDB.

17. **Accessibility (A11y) và kích thước vùng chạm chưa đạt chuẩn**
    - **Vị trí**: [main.dart](../lib/main.dart#L99-L106), [main_screen.dart](../lib/screens/main_screen.dart#L59-L70), [today_screen.dart](../lib/screens/today_screen.dart#L385-L398), [recipes_screen.dart](../lib/screens/recipes_screen.dart#L963-L966), [result_screen.dart](../lib/screens/result_screen.dart#L555)
    - **Mô tả**: Toàn bộ codebase có **0 widget `Semantics`**. `main.dart` ép `textScaler` phóng 1.08× rồi chặn trần cứng `1.25`, khiến người dùng cần cỡ chữ lớn (1.5×–2.0×) không đọc được. Nhiều vùng chạm dưới chuẩn 48×48dp: cốc nước `34×38` (`TodayScreen`), nút tim yêu thích `34×34` (`RecipesScreen`), nút back tròn `38×38` (`ResultScreen`), nhãn bottom bar `9sp` quá nhỏ.
    - **Khắc phục**: Bỏ việc clamp cứng `1.25` (nới tối đa `1.6–2.0` và làm layout linh hoạt không overflow), tăng vùng chạm tối thiểu `48×48dp`, tăng chữ bottom nav lên `11–12sp` (dùng Material 3 `NavigationBar`), bổ sung `Semantics` cho biểu đồ calo, nút icon và trạng thái chọn.

18. **Các lỗi logic UX rải rác ở Form, Camera, Rewards, Nutrition và Delete**
    - **Vị trí**:
      - [camera_screen.dart](../lib/screens/camera_screen.dart#L179): `CameraPreview` bị ép tỷ lệ khung cố định, không giữ `aspectRatio` gốc của cảm biến → méo hình preview.
      - [result_screen.dart](../lib/screens/result_screen.dart#L491): SnackBar báo lỗi validate khi sửa món hiện phía sau bottom sheet nên user không thấy; regex chặn dấu phẩy `,` thập phân.
      - [track_food_screen.dart](../lib/screens/track_food_screen.dart#L103-L148): Tìm online không hủy/đánh số request cũ → race condition; `DropdownButton` crash nếu `mealType == 'other'`; nhập gram sai bấm nút không có thông báo lỗi.
      - [today_screen.dart](../lib/screens/today_screen.dart#L544): `onDelete` không try/catch → lỗi mạng vẫn xóa card khỏi UI rồi throw unhandled exception.
      - [today_screen.dart](../lib/screens/today_screen.dart#L915-L923) vs [nutrition_screens.dart](../lib/screens/nutrition_screens.dart#L493-L498): Tỷ lệ chia calo bữa ăn mâu thuẫn (`25/35/30/10` vs `30/40/25/5`).
      - [nutrition_screens.dart](../lib/screens/nutrition_screens.dart#L769-L770) & [today_screen.dart](../lib/screens/today_screen.dart#L63): Tiêu đề luôn hiển thị "Hôm nay" ngay cả khi đang xem ngày quá khứ.
      - [rewards_screen.dart](../lib/screens/rewards_screen.dart#L99-L132): Lỗi mạng khi mở rương im lặng không báo; lỗi mạng khi mua khiên lại báo nhầm "cần 60 kim cương"; mốc hiển thị cứng `[3, 7, 14]`.
      - [onboarding_flow.dart](../lib/screens/onboarding/onboarding_flow.dart#L779-L821): `_SliderQuestion` dùng `Spacer()` trong `Column` không cuộn → overflow trên máy nhỏ hoặc font lớn.
    - **Khắc phục**: Sửa từng điểm trên (validate inline `errorText` trong `Form`, giữ tỷ lệ camera bằng `FittedBox(fit: BoxFit.cover)`, đồng bộ hằng số chia bữa ăn, rollback khi xóa bữa lỗi mạng).

---

### Mức độ: Nhỏ

19. **Dead code, package thừa và API deprecated**
    - **Vị trí**: [pubspec.yaml](../pubspec.yaml#L32) (`fl_chart` không dùng ở bất kỳ đâu), [history_screen.dart](../lib/screens/history_screen.dart), [calorie_ring.dart](../lib/widgets/calorie_ring.dart), [macro_bar.dart](../lib/widgets/macro_bar.dart), [today_screen.dart](../lib/screens/today_screen.dart#L651-L1154) (`_addMeal`, `_ProBanner`, `_MacroLine`), [app_provider.dart](../lib/providers/app_provider.dart#L24) (`_rewardedStreakMilestones`), [storage_service.dart](../lib/services/storage_service.dart#L26-L61), [camera_screen.dart](../lib/screens/camera_screen.dart#L441) (`Future.delayed(400ms)` giả lập).
    - **Khắc phục**: Gỡ `fl_chart` (hoặc dùng nó để vẽ biểu đồ cân nặng/calo thực sự), xóa hoặc nối lại `HistoryScreen` vào biểu tượng lịch, dọn 36 cảnh báo `deprecated_member_use` (`withOpacity` → `withValues(alpha: ...)`, `RadioGroup`, `initialValue`) và 35 `prefer_const_constructors`.

20. **Thiếu animation, haptic feedback và trang thái mượt cho cảm giác "có hồn"**
    - **Vị trí**: [main_screen.dart](../lib/screens/main_screen.dart), [today_screen.dart](../lib/screens/today_screen.dart#L170-L179), [recipes_screen.dart](../lib/screens/recipes_screen.dart#L923-L941), [rewards_screen.dart](../lib/screens/rewards_screen.dart#L445)
    - **Mô tả**: Vòng tròn calo và thanh macro ở `TodayScreen` dùng `CircularProgressIndicator`/`LinearProgressIndicator` tĩnh không chuyển động khi thêm bữa ăn; không có `Hero` animation giữa ảnh món ăn/công thức với màn chi tiết; mở rương kim cương, thêm nước, bấm tim yêu thích không có hiệu ứng scale/bounce hay `HapticFeedback.lightImpact()`; chuyển trang dùng `MaterialPageRoute` mặc định.
    - **Khắc phục**: Dùng giải pháp nhẹ có sẵn trong Flutter: `TweenAnimationBuilder` cho vòng calo/macro/nước/bước, `AnimatedScale` cho tim/cốc nước/mở rương, `Hero` cho ảnh món ăn & công thức, `AnimatedSwitcher` cho chuyển ngày ở `TodayScreen`, shimmer nhẹ thay `CircularProgressIndicator` trần, thêm `HapticFeedback.lightImpact()` cho thao tác nhanh.

21. **Splash screen trống, thiếu Crash Reporting / Analytics / Logging & Responsive**
    - **Vị trí**: [launch_background.xml](../android/app/src/main/res/drawable-v21/launch_background.xml), [main.dart](../lib/main.dart#L16-L19), [main.dart](../lib/main.dart#L88-L98)
    - **Mô tả**: Splash screen Android/iOS là nền trắng/đen trống mặc định; `SystemChrome.setSystemUIOverlayStyle` bị gọi lặp lại bên trong `MaterialApp.builder` (nên dùng `AnnotatedRegion` hoặc set 1 lần); khóa dọc toàn app nên không tối ưu cho tablet/màn hình gập/xoay ngang (chỉ `NutritionItemsScreen` & `AdminCenterScreen` có breakpoint/maxWidth); chưa có `FlutterError.onError` / `PlatformDispatcher.instance.onError` hay Crashlytics/Sentry.
    - **Khắc phục**: Thêm native splash (Android 12 SplashScreen API + iOS LaunchScreen), gom `SystemUiOverlayStyle` qua `AnnotatedRegion`, bổ sung `ConstrainedBox(maxWidth: 720)` cho màn hình rộng, gắn `Sentry` hoặc `Firebase Crashlytics` + `Privacy Policy` trong Settings/Onboarding.

---

## 4. Roadmap đề xuất

### Làm ngay (1–2 ngày) — Vá lỗi crash, layout vỡ & chuẩn hóa cơ bản
1. Sửa bug `Expanded` lồng nhau ở [today_screen.dart](../lib/screens/today_screen.dart#L157-L198) và bọc `Scaffold`/`AppBar` cho [fasting_screen.dart](../lib/screens/fasting_screen.dart) (tách hành động chọn lịch khỏi bắt đầu nhịn).
2. Thêm `SafeArea` cho `TodayScreen` và `RecipesScreen._catalog`.
3. Sửa `ApiClient` thành singleton dùng 1 `http.Client` + khóa mutex single-flight cho `_refreshAccessToken()`, tách thông báo lỗi người dùng khỏi log debug (`adb reverse`).
4. Đặt mức sàn an toàn cho `UserProfile.calculateTDEE` và bọc `try/catch` bước lưu profile cuối Onboarding.
5. `dispose()` toàn bộ 10+ `TextEditingController` bị rò rỉ và sửa 23 lỗi `use_build_context_synchronously`.
6. Đổi brand `CALOAI` → `YakurtLife` ở `WelcomeScreen`, chuyển font `AppTheme` sang `Inter`, bỏ `Future.delayed(400ms)` ở `CameraScreen`, xóa dead code & gỡ `fl_chart` nếu chưa dùng.

### Ngắn hạn (1–2 tuần) — Nâng tầm UX, hiệu năng & sẵn sàng Beta
1. **Tách kiến trúc & giảm god-files**: Chia `recipes_screen.dart`, `today_screen.dart`, `onboarding_flow.dart`, `settings_screen.dart` thành các widget/controller nhỏ; tách `OpenFoodFactsService` khỏi `TrackFoodScreen`.
2. **Đa ngôn ngữ chuẩn `.arb` + thống nhất UI/Dark mode**: Dọn toàn bộ chuỗi hardcode Anh–Việt, sửa màu hardcode ở `CameraScreen`/`SubscriptionScreen`/`RewardsScreen`/`TodayScreen`, bật công tắc Light/Dark/System, sửa vùng chạm ≥ 48dp & nới `textScaler`.
3. **Nâng cấp trải nghiệm cốt lõi**:
   - Lưu ảnh bữa ăn vào `ApplicationDocumentsDirectory` (kèm resize & `cacheWidth`).
   - Lazy-init tab ở `MainScreen`, chuyển `RecipesScreen` sang `SliverList.builder` + disk image cache, thêm `RefreshIndicator` cho `TodayScreen`.
   - Sửa `CameraPreview` đúng tỷ lệ, thêm flash/tap-to-focus; gắn quét mã vạch thật (`mobile_scanner`) hoặc ẩn nút Voice/Reminders giả cho đến khi làm thật.
   - Bổ sung animation nhẹ (`TweenAnimationBuilder`, `Hero`, `AnimatedScale`, `AnimatedSwitcher`, haptic feedback, skeleton loading).
4. **Chuẩn bị phát hành Android**: Đổi `applicationId` khỏi `com.example.*`, cấu hình signing release + `flavors` (dev/prod), splash screen có logo, Privacy Policy trong app, gỡ `google-services.json` khỏi git hoặc quản lý tách biệt theo flavor, tích hợp Crashlytics/Sentry.
5. **Bổ sung test**: Viết unit test cho `AppProvider`, `LifestyleProvider`, `ApiClient` (refresh token race), và widget test cho luồng `Onboarding`, `Today`, `Result`.

### Dài hạn (3–6 tuần+) — Scale, đa nền tảng & giữ chân người dùng
1. **Local DB & Offline-first sync**: Chuyển từ `SharedPreferences` sang `Drift`/`SQLite` cho nhật ký bữa ăn, lịch sử cân nặng có timestamp, hoạt động, cache công thức (có TTL/LRU), kèm hàng đợi đồng bộ (sync queue) lên backend cho cả Lifestyle & Weight.
2. **Hoàn thiện iOS**: Cấu hình `Podfile`, Google Sign-In URL scheme, Apple HealthKit (gỡ `Permission.activityRecognition` trên iOS), StoreKit IAP trong `SubscriptionScreen`, kiểm duyệt quyền `Info.plist`.
3. **Tính năng tăng giữ chân**: Biểu đồ xu hướng calo/macro/cân nặng (tận dụng `fl_chart`), Local Notifications nhắc bữa ăn/uống nước thật, chế độ xem nhanh không cần đăng nhập (Guest mode), rút gọn Onboarding từ 15 xuống 6–7 bước có nút Skip, điều hướng `go_router` hỗ trợ deep link và tối ưu responsive cho tablet/foldable.

---

## 5. Top 10 việc nên làm trước để cải thiện trải nghiệm người dùng nhiều nhất

1. **Vá ngay các lỗi vỡ giao diện rõ rệt nhất**: `Expanded` lồng nhau ở `TodayScreen`, `SafeArea` ở `Today`/`Recipes`, và bọc `Scaffold` + sửa nút chọn lịch ở `FastingScreen`.
2. **Thay toàn bộ lỗi kỹ thuật (`adb reverse`, `Exception: ...`) bằng thông báo thân thiện có nút "Thử lại"** + thêm pull-to-refresh trên màn `Today`.
3. **Đồng nhất ngôn ngữ & font chữ**: Đưa toàn bộ Welcome, Onboarding, Camera, Result, Today, TrackFood về 1 hệ thống l10n (`.arb`) không còn trộn Anh–Việt, dùng font `Inter` nhất quán và sửa nhãn `CALOAI` → `YakurtLife`.
4. **Sửa khóa refresh token ở `ApiClient` & di chuyển ảnh món ăn khỏi thư mục tạm** để người dùng không bị văng phiên bất ngờ hoặc mất ảnh nhật ký sau vài ngày.
5. **Tối ưu tốc độ mở app & cuộn mượt**: Bỏ mount đồng loạt 4 tab ở `MainScreen`, dùng `SliverList.builder` + cache/resize ảnh ở `RecipesScreen` & `MealCard`, bỏ `existsSync()` trong `build()`.
6. **Xử lý dứt điểm các tính năng "nửa vời"**: Nối camera scanner thật cho Barcode, cài thông báo thật cho Reminders (hoặc ẩn tạm nếu chưa làm), và hiện rõ phản hồi khi thêm giỏ mua sắm/validate lỗi trong bottom sheet.
7. **Rút gọn Onboarding & thêm mức sàn calo an toàn**: Giảm ma sát từ 15 bước (gộp các câu đo cơ thể/thói quen) và chặn TDEE không tụt xuống mức nguy hiểm, kèm xử lý lỗi mạng ở bước lưu cuối.
8. **Mở khóa Dark mode & đồng nhất bảng màu**: Xóa màu hardcode ở `CameraScreen`, `SubscriptionScreen`, `RewardsScreen`, `TodayScreen` để app nhất quán theo `AppPalette` ở cả 2 chế độ sáng/tối.
9. **Thêm chuyển động & phản hồi xúc giác tinh tế**: Animate vòng calo/macro/nước, `Hero` cho ảnh món ăn & công thức, `AnimatedScale` + `HapticFeedback` khi mở rương, bấm tim, cộng nước.
10. **Cải thiện Accessibility & điều hướng lịch sử**: Tăng vùng chạm lên tối thiểu 48dp, tăng cỡ chữ bottom nav, nới giới hạn `textScaler`, bổ sung `Semantics`, và nối màn `HistoryScreen` (đã viết sẵn nhưng bị bỏ quên) để người dùng xem tổng quan lịch tháng & chuỗi ngày đạt mục tiêu.
