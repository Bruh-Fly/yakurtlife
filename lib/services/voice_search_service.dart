import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_to_text.dart';

enum VoiceErrorKind {
  unavailable,
  permissionDenied,
  permissionPermanentlyDenied,
  timeout,
  generic,
}

class VoiceAvailability {
  const VoiceAvailability({
    required this.supported,
    this.localeId,
  });

  final bool supported;
  final String? localeId;
}

class VoiceSearchService {
  VoiceSearchService({SpeechToText? speech})
      : _speech = speech ?? SpeechToText();

  final SpeechToText _speech;
  bool _initialized = false;
  bool _available = false;
  List<LocaleName> _locales = const [];
  VoidCallback? _onDone;
  ValueChanged<VoiceErrorKind>? _onError;

  bool get isListening => _speech.isListening;

  static const Map<String, String> _preferredLocaleByLang = {
    'vi': 'vi_VN',
    'en': 'en_US',
    'es': 'es_ES',
    'fr': 'fr_FR',
    'zh': 'zh_CN',
    'hi': 'hi_IN',
    'ar': 'ar_SA',
  };

  /// Pure locale matching helper so locale fallback behavior is unit-testable.
  static String? matchLocaleId(
    String languageCode,
    Iterable<String> availableLocaleIds,
  ) {
    final normalizedLang = languageCode.toLowerCase().trim();
    final preferred = _preferredLocaleByLang[normalizedLang];
    final available = availableLocaleIds.toList();
    if (available.isEmpty) {
      return null;
    }
    if (preferred != null) {
      for (final id in available) {
        if (id.replaceAll('-', '_').toLowerCase() == preferred.toLowerCase()) {
          return id;
        }
      }
    }
    for (final id in available) {
      final prefix = id.replaceAll('-', '_').split('_').first.toLowerCase();
      if (prefix == normalizedLang) {
        return id;
      }
    }
    return null;
  }

  Future<VoiceAvailability> checkAvailability(String languageCode) async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return const VoiceAvailability(supported: false);
    }
    if (!_initialized) {
      try {
        _available = await _speech.initialize(
          onError: _handleError,
          onStatus: _handleStatus,
        );
        _initialized = true;
        if (_available) {
          _locales = await _speech.locales();
        }
      } catch (_) {
        _available = false;
        _initialized = true;
      }
    }
    if (!_available) {
      return const VoiceAvailability(supported: false);
    }
    final localeId = matchLocaleId(
      languageCode,
      _locales.map((l) => l.localeId),
    );
    if (_locales.isNotEmpty && localeId == null) {
      return const VoiceAvailability(supported: false);
    }
    return VoiceAvailability(
      supported: true,
      localeId: localeId ?? _preferredLocaleByLang[languageCode],
    );
  }

  Future<VoiceErrorKind?> startListening({
    required String languageCode,
    required ValueChanged<String> onRecognized,
    required VoidCallback onDone,
    required ValueChanged<VoiceErrorKind> onError,
  }) async {
    _onDone = onDone;
    _onError = onError;

    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return VoiceErrorKind.unavailable;
    }

    var micStatus = await Permission.microphone.status;
    if (!micStatus.isGranted && !micStatus.isPermanentlyDenied) {
      micStatus = await Permission.microphone.request();
    }
    if (micStatus.isPermanentlyDenied || micStatus.isRestricted) {
      return VoiceErrorKind.permissionPermanentlyDenied;
    }
    if (!micStatus.isGranted) {
      return VoiceErrorKind.permissionDenied;
    }

    final availability = await checkAvailability(languageCode);
    if (!availability.supported) {
      return VoiceErrorKind.unavailable;
    }

    try {
      await _speech.listen(
        onResult: (result) {
          final text = result.recognizedWords.trim();
          if (text.isNotEmpty) {
            onRecognized(text);
          }
          if (result.finalResult) {
            _onDone?.call();
          }
        },
        listenOptions: SpeechListenOptions(
          listenFor: const Duration(seconds: 12),
          pauseFor: const Duration(seconds: 3),
          localeId: availability.localeId,
          cancelOnError: true,
          partialResults: true,
        ),
      );
      return null;
    } catch (_) {
      return VoiceErrorKind.generic;
    }
  }

  Future<void> stop() async {
    try {
      if (_speech.isListening) {
        await _speech.stop();
      }
    } catch (_) {}
  }

  Future<void> dispose() async {
    _onDone = null;
    _onError = null;
    try {
      await _speech.cancel();
    } catch (_) {}
  }

  void _handleStatus(String status) {
    if (status == SpeechToText.doneStatus ||
        status == SpeechToText.notListeningStatus) {
      _onDone?.call();
    }
  }

  void _handleError(SpeechRecognitionError error) {
    final msg = error.errorMsg.toLowerCase();
    if (msg.contains('timeout') || msg.contains('no_match')) {
      _onError?.call(VoiceErrorKind.timeout);
    } else if (msg.contains('permission')) {
      _onError?.call(VoiceErrorKind.permissionDenied);
    } else {
      _onError?.call(VoiceErrorKind.generic);
    }
    _onDone?.call();
  }
}
