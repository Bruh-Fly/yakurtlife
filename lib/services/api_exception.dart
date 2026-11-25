import 'package:flutter/foundation.dart';

/// Structured API/network error that separates user-facing translated messages
/// from internal technical details (which are only logged in debug mode).
class ApiException implements Exception {
  const ApiException({
    required this.code,
    required this.userMessage,
    this.debugMessage,
    this.statusCode,
  });

  final String code;
  final String userMessage;
  final String? debugMessage;
  final int? statusCode;

  void logIfDebug() {
    if (kDebugMode && debugMessage != null && debugMessage!.isNotEmpty) {
      debugPrint('[ApiException:$code] $debugMessage');
    }
  }

  @override
  String toString() => userMessage;

  static String userMessageFor(
    Object error, {
    String languageCode = 'vi',
  }) {
    if (error is ApiException) {
      return error.userMessage;
    }
    return defaultMessage(languageCode: languageCode);
  }

  static String defaultMessage({String languageCode = 'vi'}) {
    return languageCode == 'vi'
        ? 'Đã xảy ra sự cố kết nối. Vui lòng thử lại sau.'
        : 'Something went wrong while connecting. Please try again.';
  }

  static String timeoutMessage({String languageCode = 'vi'}) {
    return languageCode == 'vi'
        ? 'Máy chủ phản hồi chậm. Vui lòng thử lại sau giây lát.'
        : 'The server is taking too long to respond. Please try again shortly.';
  }

  static String networkMessage({String languageCode = 'vi'}) {
    return languageCode == 'vi'
        ? 'Không có kết nối mạng hoặc máy chủ tạm thời không khả dụng.'
        : 'Unable to reach the server. Check your internet connection and try again.';
  }

  static String unauthorizedMessage({String languageCode = 'vi'}) {
    return languageCode == 'vi'
        ? 'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.'
        : 'Your session has expired. Please sign in again.';
  }

  static String rateLimitedMessage({String languageCode = 'vi'}) {
    return languageCode == 'vi'
        ? 'Bạn đã dùng hết lượt phân tích món ăn hôm nay. Lượt mới sẽ có lúc 0 giờ.'
        : 'You have used today’s food analysis allowance. New scans are available at midnight.';
  }
}
