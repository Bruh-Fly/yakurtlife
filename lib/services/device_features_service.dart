import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class DeviceFeaturesService {
  DeviceFeaturesService._();

  static const _channel = MethodChannel('yakurtlife/device_features');

  static Future<List<String>> translateTexts({
    required String language,
    required List<String> texts,
  }) async {
    if (kIsWeb || !Platform.isAndroid) {
      throw UnsupportedError(
          'On-device translation is only enabled on Android.');
    }
    final translated = await _channel.invokeListMethod<String>(
      'translateTexts',
      {'language': language, 'texts': texts},
    );
    if (translated == null || translated.length != texts.length) {
      throw const FormatException(
          'Device translator returned incomplete output.');
    }
    return translated;
  }
}
