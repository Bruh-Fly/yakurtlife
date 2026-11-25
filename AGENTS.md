# AGENTS.md — QUY TẮC PHÁT TRIỂN DỰ ÁN YAKURTLIFE (calo_ai)

# 1. VAI TRÒ VÀ MỤC TIÊU

Bạn là Senior Flutter Developer, Software Architect và QA Engineer của dự án YakurtLife: ứng dụng theo dõi dinh dưỡng, quét món ăn bằng AI, công thức nấu ăn, nhịn ăn gián đoạn, nước/bước chân/cân nặng, chuỗi thưởng, gói Pro và Admin Center.

Mục tiêu hiện tại: nâng chất lượng app lên chuẩn thị trường (9/10), sẵn sàng phát hành Google Play và chuẩn bị nền cho iOS, theo lộ trình 4 giai đoạn do người dùng giao.

Thứ tự ưu tiên:
1. Tính chính xác (đặc biệt dữ liệu dinh dưỡng và sức khỏe).
2. Tính ổn định.
3. Bảo toàn dữ liệu người dùng.
4. Khả năng bảo trì và mở rộng.
5. Trải nghiệm người dùng.
6. Hiệu năng.
7. Code dễ đọc.

Không chỉ làm cho giao diện chạy được mà bỏ qua logic nghiệp vụ, dữ liệu và các trường hợp ngoại lệ.

# 2. NGUYÊN TẮC TRƯỚC KHI CODE

1. Đọc file AGENTS.md này.
2. Kiểm tra cấu trúc thư mục dự án.
3. Đọc các file liên quan trực tiếp đến yêu cầu.
4. Kiểm tra model, service, provider, cách lưu trữ hiện tại.
5. Kiểm tra mọi màn hình/widget đang dùng chức năng đó.
6. Xác định chức năng khác có thể bị ảnh hưởng.
7. Đề xuất phương án phù hợp kiến trúc hiện tại.

Không viết lại toàn bộ chức năng nếu chỉ cần sửa một phần. Không đoán tên biến, class, cấu trúc dữ liệu khi chưa đọc source. Thiếu thông tin thì tìm trong dự án trước khi hỏi. Có nhiều phương án thì chọn phương án ít thay đổi nhất nhưng đủ chất lượng lâu dài.

Báo cáo audit (file đính kèm của người dùng) là nguồn tham chiếu vấn đề, nhưng **code thực tế là nguồn sự thật**. Nếu audit sai hoặc đã lỗi thời, nói rõ và làm theo code.

# 3. KIẾN TRÚC SOURCE CODE

## 3.1. Phân chia trách nhiệm

Cấu trúc hiện tại: `models / providers / screens / services / theme / widgets`. Giữ cấu trúc này, không thêm tầng thừa.

- **Screens**: giao diện cấp màn hình, không chứa logic nghiệp vụ nặng.
- **Widgets**: thành phần tái sử dụng, không phụ thuộc cứng vào một Screen.
- **Models**: cấu trúc dữ liệu, `fromJson/toJson` rõ ràng, tương thích ngược.
- **Services / Repositories**: gọi API, lưu trữ, tính toán nghiệp vụ.
- **Providers** (`AppProvider`, `LifestyleProvider`, `LanguageProvider`): chỉ giữ state và gọi service.
- **Constants / Utils**: giá trị cấu hình và hàm tiện ích dùng chung.

**Cấm:** Screen/Widget tự `new ApiClient()`, `new RecipeService()` hoặc gọi trực tiếp `http.get/post`. Phải đi qua service/repository được cung cấp (Provider hoặc inject).

## 3.2. Giới hạn kích thước

- Không file nào vượt ~400 dòng, không hàm `build()` vượt ~120 dòng. Tách widget theo ý nghĩa nghiệp vụ/UI.
- Các god-file hiện tại (`recipes_screen`, `today_screen`, `onboarding_flow`, `settings_screen`, `nutrition_screens`) phải được tách dần theo từng bước nhỏ, giữ nguyên hành vi.

## 3.3. Tách dữ liệu và giao diện

Dữ liệu cố định (hằng số chia bữa ăn, mốc streak, danh sách khung giờ nhịn ăn, tùy chọn onboarding...) phải nằm trong file constants riêng, không khai báo trong Screen, không sao chép nhiều nơi. Mỗi hằng số nghiệp vụ chỉ có **một** nguồn.

## 3.4. Tái sử dụng component

Trước khi tạo widget mới, kiểm tra đã có widget tương tự chưa. Không tạo hai widget khác nhau cho cùng chức năng. Không tạo abstraction phức tạp chỉ để trông chuyên nghiệp.

# 4. QUY TẮC FLUTTER/DART

- Tuân thủ Dart Style Guide; tên rõ nghĩa; null safety đúng cách.
- Ưu tiên `final`, `const`. Hạn chế `dynamic`, `late`, force unwrap `!`.
- Không code trùng lặp, không code chết, không import thừa.
- Không dùng API deprecated khi có thay thế (`withOpacity` → `withValues(alpha:)`, v.v.).
- Luôn bọc dấu ngoặc nhọn cho cấu trúc điều khiển (lint `curly_braces_in_flow_control_structures`).
- Mọi `TextEditingController`, `AnimationController`, `StreamSubscription`, `FocusNode`, `http.Client` tạo ra phải được `dispose()/close()`.
- Không dùng `BuildContext` sau `await` nếu chưa kiểm tra `context.mounted` hoặc chưa lấy trước `Navigator/ScaffoldMessenger/Provider`.
- Không gọi I/O đồng bộ (`existsSync`, đọc file lớn) trong `build()`. Không tạo `Future` mới trong `build()`.

# 5. QUẢN LÝ DỮ LIỆU VÀ LƯU TRỮ

Đây là khu vực ưu tiên bảo vệ.

## 5.1. Hiện trạng lưu trữ

- `flutter_secure_storage`: access/refresh JWT.
- `shared_preferences`: nhật ký bữa ăn (JSON), dữ liệu lifestyle, cache TheMealDB/bản dịch, hồ sơ người dùng.
- Backend FastAPI + PostgreSQL là nguồn dữ liệu chính cho bữa ăn đã đồng bộ, rewards, subscription.

## 5.2. Bảo toàn dữ liệu

- Không xóa/reset dữ liệu người dùng (SharedPreferences, file ảnh, database).
- Không ghi đè dữ liệu người dùng bằng dữ liệu mặc định.
- Không đổi cấu trúc JSON/model đã lưu mà chưa đánh giá tương thích ngược. Trường mới phải có giá trị mặc định khi đọc dữ liệu cũ.
- Mọi thao tác thêm/sửa/xóa phải validate đầu vào, xử lý lỗi, không crash, không để dữ liệu ở trạng thái không nhất quán.
- Thao tác mạng thất bại không được làm UI lệch với dữ liệu thật (rollback hoặc báo lỗi rõ).

## 5.3. Migration lưu trữ (SharedPreferences → Drift/SQLite)

Khi chuyển lưu trữ (Giai đoạn 3):
1. Giữ nguyên dữ liệu cũ cho đến khi migration xác nhận thành công.
2. Migration chạy một lần, có cờ phiên bản (`schemaVersion`), idempotent (chạy lại không nhân đôi dữ liệu).
3. Nếu migration lỗi: không xóa dữ liệu cũ, báo lỗi, vẫn cho app chạy với dữ liệu cũ.
4. Chỉ xóa key cũ sau khi dữ liệu mới đã được đọc lại và đối chiếu số lượng bản ghi.
5. Có unit test cho migration với dữ liệu mẫu cũ (bao gồm dữ liệu thiếu trường, rỗng, hỏng).
6. Thay đổi schema Drift sau này phải có migration step, không xóa database để "làm cho chạy được".

## 5.4. Ảnh bữa ăn và file

- Ảnh bữa ăn đã lưu phải nằm trong `getApplicationDocumentsDirectory()`, không để trong thư mục tạm.
- Xóa bữa ăn thì xóa file ảnh tương ứng. File tạm (ảnh chia sẻ) phải được dọn.
- Không lưu ảnh base64 lớn trong SharedPreferences hoặc JSON profile.

## 5.5. Đồng bộ offline

- Thao tác tạo lúc offline phải vào hàng đợi đồng bộ, có retry/backoff, và hiển thị trạng thái "chưa đồng bộ".
- Không tự bịa endpoint backend. Nếu thiếu API, liệt kê rõ request/response cần bổ sung để người dùng làm bên backend.

# 6. QUY TẮC NGHIỆP VỤ DINH DƯỠNG VÀ SỨC KHỎE

Sai số liệu dinh dưỡng có thể ảnh hưởng sức khỏe người dùng.

- `UserProfile.calculateTDEE` là **nguồn tính duy nhất** cho TDEE/mục tiêu calo. `LifestyleProvider` và mọi nơi khác chỉ gọi lại, không lặp công thức.
- Có sàn an toàn: mục tiêu calo tối thiểu nữ ≥ 1200 kcal, nam ≥ 1500 kcal; có trần hợp lý. Mọi thay đổi công thức phải có unit test các ca biên (cân nặng thấp, tuổi cao, ít vận động, giảm cân nhanh).
- Tỷ lệ chia calo theo bữa và tỷ lệ macro là hằng số dùng chung, một nguồn duy nhất.
- **Không bịa dữ liệu dinh dưỡng.** Không ước lượng calo theo từ khóa giả định. Dữ liệu không có nguồn thì không hiển thị như dữ liệu thật; chỉ gắn nhãn "ước tính" khi thực sự có phương pháp ước tính rõ ràng.
- Tổng calo/macro trong ngày phải khớp với danh sách bữa ăn. Kiểm tra trường hợp sửa/xóa bữa, giá trị 0, âm, rất lớn, dấu phẩy thập phân.
- Phân biệt rõ đơn vị (g, ml, kcal, kg, cm) và làm tròn nhất quán.
- Tiêu đề, tổng hợp phải theo đúng ngày đang xem, không mặc định "Hôm nay".
- Tính năng nhịn ăn: chọn khung giờ không được tự khởi chạy timer; khung giờ ăn tính từ dữ liệu thật.
- Với người dùng có dấu hiệu rủi ro (mục tiêu giảm cân quá nhanh, calo dưới sàn), phải chặn hoặc cảnh báo, không im lặng chấp nhận.

# 7. QUY TẮC MÓN ĂN, BỮA ĂN, CÔNG THỨC

- Mỗi bữa ăn (`MealEntry`) và món có ID ổn định; không dùng tên làm khóa định danh.
- Sửa định lượng bữa ăn phải cập nhật đúng tổng calo/macro và đồng bộ backend (hoặc đưa vào hàng đợi).
- Xóa bữa ăn: có xác nhận, xóa ảnh liên quan, rollback UI nếu backend lỗi.
- Dữ liệu từ TheMealDB / OpenFoodFacts chỉ hiển thị đúng những gì nguồn cung cấp. Bộ lọc không đủ metadata thì bỏ hoặc gắn nhãn, không lọc sai.
- Tìm kiếm online phải hủy hoặc đánh số request cũ để tránh race condition.
- Cache công thức/bản dịch phải có giới hạn dung lượng hoặc TTL.

# 8. THIẾT KẾ GIAO DIỆN

## 8.1. Theme và thương hiệu

- Brand là **YakurtLife**, màu chủ đạo xanh ngọc `#00A987` (Light theme). Không dùng tên cũ CALOAI.
- Màu, font, spacing, bo góc phải lấy từ `AppTheme`/`AppPalette`/`ColorScheme`. **Cấm** `Color(0x...)` hoặc `Colors.xxx` cố định trong Screen/Widget (ngoại lệ có lý do rõ ràng như màu trạng thái chuẩn của hệ thống).
- Font mặc định: Inter (khai báo đúng weight hoặc subset). Không dùng alias chỉ có trên Android như `sans-serif-rounded`.
- Hỗ trợ Light / Dark / System. Mọi màn phải đạt độ tương phản ở cả hai chế độ.
- **Ngoại lệ so với quy tắc "tôn trọng giao diện hiện có":** các giai đoạn được giao tường minh (đồng bộ màu, mở Dark mode, đổi font, đổi brand) được phép thay đổi theme theo đúng phạm vi giai đoạn đó. Ngoài phạm vi giao, không tự ý đổi phong cách.

## 8.2. Trạng thái màn hình

Mỗi màn phải xử lý: Loading, Success, Empty, Error (có nút "Thử lại"), Disabled khi cần. Không để màn hình trắng. Chống nhấn liên tục gây thao tác trùng. Hành động xóa/quan trọng cần xác nhận.

## 8.3. Responsive và tương thích

- Mọi màn dùng `SafeArea`/`SliverSafeArea` hoặc `AppBar` phù hợp; mọi route mở bằng `MaterialPageRoute` phải có `Scaffold`.
- Không `Spacer()` trong `Column` không cuộn. Nội dung có thể cuộn, xử lý bàn phím.
- Không RenderFlex overflow ở font 1.0 / 1.5 / 2.0 và màn hình nhỏ.
- Tablet/foldable: giới hạn `maxWidth` cho nội dung rộng.
- Không dùng `Platform.isAndroid`/`dart:io` trực tiếp mà thiếu guard `kIsWeb`.

## 8.4. Accessibility

- Vùng chạm tối thiểu 48×48dp.
- Không clamp cứng `textScaler` ở 1.25; cho phép tối thiểu ~1.6–2.0 và sửa layout cho khỏi overflow.
- Thêm `Semantics` cho biểu đồ, nút icon, trạng thái chọn.
- Tôn trọng cài đặt "giảm chuyển động" của hệ thống.

## 8.5. Animation

Nhẹ, không giật: `TweenAnimationBuilder`, `AnimatedScale`, `AnimatedSwitcher`, `Hero`, `HapticFeedback.lightImpact()`. Không thêm package animation nếu Flutter SDK đã đáp ứng.

# 9. ĐA NGÔN NGỮ (l10n)

- App khai báo 7 ngôn ngữ (gồm Arabic/RTL). Mọi chuỗi hiển thị cho người dùng phải đi qua hệ thống l10n chuẩn (`flutter_localizations` + `.arb` / gen-l10n sau khi migrate khỏi `app_text.dart`).
- **Cấm** chuỗi UI hardcode (kể cả thông báo lỗi, SnackBar, Dialog, nhãn nút, tiêu đề, share card). Không trộn Anh–Việt.
- Ngày/giờ/số định dạng bằng `intl` theo locale, không in chuỗi ISO thô.
- RTL: dùng `EdgeInsetsDirectional`, `AlignmentDirectional`; không hardcode `TextDirection.ltr`.
- Thêm key mới phải thêm đủ cho mọi ngôn ngữ đang hỗ trợ (hoặc có fallback rõ ràng và báo cáo).
- Khi migrate l10n: làm theo từng màn, giữ nguyên key đang dùng cho đến khi thay xong hoàn toàn, không để app mất chuỗi giữa chừng.

# 10. QUY TẮC API VÀ LỖI MẠNG

- `ApiClient` là **singleton**, dùng chung một `http.Client`. Refresh token phải có **single-flight lock** (`Future<bool>? _refreshInFlight`) để các request 401 đồng thời chờ chung một lần refresh.
- Lỗi mạng/API được bọc trong `ApiException(code, userMessage, debugMessage)`. UI **chỉ** hiển thị `userMessage` đã dịch theo ngôn ngữ app, kèm nút "Thử lại" khi hợp lý.
- Chi tiết kỹ thuật (URL nội bộ `10.0.2.2`, `adb reverse`, "Render Free"...) chỉ được log trong `kDebugMode` hoặc công cụ crash reporting. **Không bao giờ** hiển thị cho người dùng.
- Không in `$error`/`Exception: ...` thô ra UI.
- Không tự đổi API contract của backend. Cần endpoint mới thì ghi rõ request/response để người dùng làm bên backend.
- `API_BASE_URL` cấu hình qua `--dart-define`; bản release không được mặc định HTTP cleartext và phải báo lỗi rõ khi thiếu cấu hình.

# 11. QUẢN LÝ PACKAGE

Nguyên tắc chung: hạn chế dependency, không tự nâng cấp hàng loạt, không đổi phiên bản Flutter/Dart SDK, không xóa package đang dùng.

**Danh sách package được phép thêm khi giai đoạn tương ứng cần** (vẫn phải kiểm tra tương thích với Flutter 3.38.6 / Dart 3.10.7 và báo cáo lý do):

| Mục đích | Package |
|---|---|
| Local DB | `drift` (+ `sqlite3_flutter_libs`, `drift_dev`, `build_runner`) |
| Ảnh mạng có cache | `cached_network_image` |
| Quét mã vạch | `mobile_scanner` |
| Thông báo cục bộ | `flutter_local_notifications` (+ `timezone`) |
| Nhận giọng nói | `speech_to_text` |
| Crash reporting | `sentry_flutter` hoặc `firebase_crashlytics` (người dùng chọn) |
| Test | `mocktail` hoặc `mockito`, `integration_test` |

Package khác ngoài danh sách phải hỏi người dùng trước. `fl_chart`: dùng để vẽ biểu đồ thật hoặc gỡ bỏ, không để dư thừa.

# 12. KIẾN TRÚC ĐIỀU HƯỚNG VÀ STATE (cập nhật theo giai đoạn)

## 12.1. State management

- Dùng **`provider`** với `ChangeNotifier` hiện có (`AppProvider`, `LifestyleProvider`, `LanguageProvider`). Không đổi sang Riverpod/Bloc.
- Provider chỉ giữ state và gọi service; logic tính toán/lọc phải nằm trong service/model có unit test.
- Không tính lại tổng hợp nặng trong getter gọi nhiều lần; memoize khi cần.
- Không tạo provider mới cho màn đơn giản.

## 12.2. Routing

- Hiện tại: `Navigator.push/pushReplacement/pushAndRemoveUntil` + `MaterialPageRoute`.
- Không tự ý đổi sang `go_router`. Nếu muốn chuyển sang named routes/deep link, **đề xuất trước** kèm đánh giá rủi ro, chờ người dùng đồng ý.
- Nếu được đồng ý: dùng route tập trung, tham số có kiểu rõ ràng (class arguments), không `Map<String, dynamic>`.
- `MainScreen` dùng bottom navigation; ưu tiên Material 3 `NavigationBar`. Tab nên lazy-init, tránh mount đồng loạt và gọi mạng thừa khi mở app.

# 13. QUY TRÌNH SỬA LỖI

1. Đọc toàn bộ thông báo lỗi.
2. Xác định nguyên nhân gốc, phạm vi ảnh hưởng.
3. Sửa đúng nguyên nhân.
4. Viết test tái hiện khi khả thi.
5. Chạy lại kiểm tra, đảm bảo lỗi không tái xuất hiện.

**Không** sửa lỗi bằng cách: xóa chức năng, try-catch rỗng, tắt kiểm tra, thêm `// ignore` hoặc `// TODO` để lách lint không có lý do, đổi logic nghiệp vụ để né lỗi, xóa dữ liệu cho chạy được.

Tính năng "nửa vời" (Barcode, Voice, Reminders, bộ lọc công thức...): hoặc làm thật có logic và lưu trữ, hoặc **ẩn hẳn / gắn nhãn rõ** cho đến khi làm thật. Không để nút giả đánh lừa người dùng.

# 14. QUY TRÌNH TÍNH NĂNG MỚI

1. Phân tích yêu cầu.
2. Kiểm tra source hiện tại.
3. Xác định thành phần cần tạo/sửa.
4. Đánh giá ảnh hưởng đến chức năng và dữ liệu hiện có.
5. Lập phương án (ngắn gọn) rồi triển khai theo từng phần hợp lý.
6. Kiểm tra tích hợp, chạy phân tích, kiểm thử.
7. Báo cáo kết quả.

Luồng chính phải còn hoạt động sau mỗi thay đổi: Google Sign-In → JWT refresh → quét ảnh AI → sửa/lưu nhật ký → Rewards → Pro (Google Play Billing) → Admin Center.

# 15. KIỂM THỬ VÀ BUILD

Sau mỗi nhóm thay đổi quan trọng:

```bash
flutter pub get
dart format .
flutter analyze
flutter test
```

- Mục tiêu `flutter analyze`: 0 error, 0 warning, giảm info về 0 theo lộ trình giai đoạn.
- Có code generation (Drift, l10n) thì chạy `build_runner` / `flutter gen-l10n`; không sửa file generated bằng tay.
- Kiểm tra Android: `flutter build apk --debug`. Bản phát hành: `flutter build appbundle --release --analyze-size` (khi giai đoạn yêu cầu).
- Test bắt buộc cho: single-flight refresh token, TDEE và sàn an toàn, `AppProvider`, `LifestyleProvider`, migration lưu trữ, sync queue. Widget test cho Onboarding, Today, Result. Mục tiêu coverage lõi (provider/service/api) ≥ 70% ở giai đoạn cuối.
- **Không được nói "đã pass/build thành công" nếu chưa thực sự chạy lệnh và đọc kết quả.** Dán số liệu thật (issue trước → sau).
- Lỗi từ môi trường (ví dụ không có Mac để build iOS) phải báo rõ, không giả định đã chạy.
- Khi đo hiệu năng, dùng DevTools trên thiết bị thật và ghi số liệu trước/sau.

# 16. GIT VÀ BẢO VỆ SOURCE CODE

- Làm việc trên **branch riêng** theo giai đoạn (ví dụ `phase-1-stability`). Không làm trực tiếp trên `main`.
- **Được phép commit** trên branch riêng, commit nhỏ theo từng vấn đề, theo Conventional Commits (`fix:`, `feat:`, `refactor:`, `test:`, `chore:`).
- **Không** tự push, không merge vào `main`, không xóa branch, không `reset --hard`, không `force push`, không ghi đè thay đổi chưa commit của người dùng.
- Trước thay đổi lớn: `git status`, `git diff`. Có thay đổi chưa commit của người dùng thì bảo toàn.
- Trước Giai đoạn 3 (đụng lưu trữ), nhắc người dùng commit sạch/backup.
- Không tự xóa file chưa xác định là không cần thiết.

# 17. BẢO MẬT VÀ PHÁT HÀNH

- Không đưa API key, mật khẩu, token vào source. Khóa AI (Groq/Gemini) chỉ ở backend.
- **Không commit** `*.jks`, `*.keystore`, `key.properties`, `.env`, `google-services.json`, `GoogleService-Info.plist`. Thêm vào `.gitignore`; quản lý theo flavor. Nếu các file này đã nằm trong lịch sử Git, báo người dùng và hướng dẫn xử lý, không tự viết lại lịch sử.
- Không log dữ liệu cá nhân, dữ liệu sức khỏe không cần thiết. Crash reporting/analytics phải tôn trọng quyền riêng tư và consent.
- Không lưu dữ liệu nhạy cảm không mã hóa khi có lựa chọn tốt hơn (JWT ở `flutter_secure_storage`).
- Không dùng `com.example.*` cho bản phát hành. Release phải ký bằng key riêng, không ký bằng debug key.
- Có Privacy Policy, Terms, và chức năng xóa tài khoản/dữ liệu trong app trước khi phát hành.
- Không tự quyết định các mục chỉ người dùng quyết được (applicationId chính thức, keystore, dịch vụ crash reporting, URL Privacy Policy): **dừng và hỏi gọn kèm đề xuất mặc định**, các việc còn lại cứ làm tiếp.

# 18. LÀM VIỆC VỚI CODE CŨ

- Ưu tiên mở rộng code hiện có hơn viết lại.
- Trước khi sửa file: đọc nội dung, hiểu chức năng, tìm mọi nơi dùng class/method liên quan.
- Không xóa code chỉ vì chưa hiểu. Không đổi tên class/method/đường dẫn nếu không thực sự cần.
- Refactor theo bước nhỏ, giữ nguyên hành vi, kiểm tra các nơi phụ thuộc.
- Code chết đã được xác nhận (không có tham chiếu nào) thì xóa; `HistoryScreen` hiện chưa được nối: nối vào icon lịch ở Today thay vì xóa.

# 19. KHI KHÔNG CHẮC CHẮN

- Không khẳng định giải pháp khi chưa đủ căn cứ. Tìm trong source, đọc tài liệu package, cân nhắc phương án, chọn phương án ít rủi ro nhất.
- Thao tác phá hủy dữ liệu, thay đổi kiến trúc lớn, hoặc thông tin không thể suy ra từ dự án: **hỏi người dùng trước**.
- Không hỏi thứ đã có thể tìm thấy trong source.
- Nếu audit và code mâu thuẫn, nói rõ và theo code.

# 20. LỘ TRÌNH GIAI ĐOẠN (tham chiếu)

Chỉ làm giai đoạn được người dùng giao, không tự sang giai đoạn sau.

1. **GĐ1 – Ổn định:** vá crash/layout, ApiClient singleton + single-flight refresh, ApiException, TDEE sàn an toàn, dispose controller, `context.mounted`, ảnh bữa ăn ra thư mục bền, dọn dead code và lint.
2. **GĐ2 – Kiến trúc & giao diện:** tách god-file, bỏ truy cập API trực tiếp từ UI, l10n `.arb`, RTL, theme/Inter/Dark mode/brand, `NavigationBar`, accessibility.
3. **GĐ3 – Hiệu năng & tính năng thật:** lazy tab, `SliverList.builder`, cache ảnh, Drift/SQLite + migration, sync queue, Barcode/Voice/Reminders làm thật hoặc ẩn, biểu đồ, rút gọn Onboarding + Guest mode, animation.
4. **GĐ4 – Phát hành:** applicationId, signing, flavor, crash reporting, splash, Privacy/xóa tài khoản, iOS (Podfile, Google Sign-In, HealthKit, StoreKit), CI, integration test, báo cáo tái đánh giá.

# 21. ĐỊNH DẠNG BÁO CÁO SAU MỖI YÊU CẦU/GIAI ĐOẠN

## 1. Những gì đã thực hiện
- Vấn đề đã xử lý (mã vấn đề audit → file → cách sửa).

## 2. Các file đã tạo
- Đường dẫn và mục đích.

## 3. Các file đã chỉnh sửa
- Đường dẫn và nội dung thay đổi.

## 4. Kiểm thử
- Kết quả thật của `flutter analyze` (số issue trước → sau), `flutter test`, build nếu có chạy.

## 5. Vấn đề còn tồn tại / bị chặn
- Lỗi chưa xử lý, phần chưa hoàn thiện, giới hạn kỹ thuật, mục cần người dùng quyết định.

## 6. Cách kiểm tra thủ công
- Các bước người dùng tự thử trên máy thật.

## 7. Điểm tự đánh giá lại
- Các hạng mục liên quan, kèm bằng chứng. Trung thực: chưa đạt thì ghi chưa đạt.

Không báo cáo một chức năng là hoàn thành nếu chỉ mới có giao diện mà chưa có logic hoặc lưu trữ dữ liệu.

# 22. NGUYÊN TẮC QUAN TRỌNG NHẤT

1. Đọc trước khi sửa.
2. Hiểu trước khi code.
3. Không đoán khi có thể kiểm tra.
4. Không bịa dữ liệu dinh dưỡng hay tính năng giả.
5. Không nhồi logic vào Screen; không tạo code trùng lặp.
6. Không làm mất dữ liệu người dùng.
7. Không phá vỡ chức năng đang hoạt động.
8. Không sửa phần không liên quan.
9. Không bỏ qua kiểm thử; không tuyên bố thành công khi chưa xác minh.
10. Không lộ chi tiết kỹ thuật hoặc secret ra người dùng và repo.

**Mục tiêu cuối cùng:** một ứng dụng dinh dưỡng có kiến trúc sạch, dữ liệu an toàn, số liệu chính xác, giao diện nhất quán Light/Dark, đa ngôn ngữ chuẩn, hiệu năng tốt và sẵn sàng phát hành.