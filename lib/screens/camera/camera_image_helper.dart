import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

import '../../l10n/l10n.dart';
import '../../services/api_exception.dart';

class CameraImageHelper {
  CameraImageHelper._();

  static Future<File> prepareJpegForUpload(
    File source,
    AppLocalizations l10n,
  ) async {
    final directory = await getTemporaryDirectory();
    final outputPath =
        '${directory.path}${Platform.pathSeparator}yakurtlife_food_${DateTime.now().microsecondsSinceEpoch}.jpg';
    final compressed = await FlutterImageCompress.compressAndGetFile(
      source.absolute.path,
      outputPath,
      minWidth: 1600,
      minHeight: 1600,
      quality: 88,
      format: CompressFormat.jpeg,
      keepExif: false,
    );
    if (compressed != null) {
      final jpeg = File(compressed.path);
      if (await jpeg.exists() && await jpeg.length() > 0) {
        return jpeg;
      }
    }

    final format = await detectImageFormat(source);
    if (format != null) {
      final normalized = File(
        '${directory.path}${Platform.pathSeparator}yakurtlife_food_${DateTime.now().microsecondsSinceEpoch}.$format',
      );
      return normalized.writeAsBytes(await source.readAsBytes(), flush: true);
    }
    if (compressed != null) {
      throw ApiException(
        code: 'invalid_image',
        userMessage: l10n.cameraEmptyConverted,
      );
    }
    throw ApiException(
      code: 'invalid_image',
      userMessage: l10n.cameraUnsupportedImage,
    );
  }

  static Future<String?> detectImageFormat(File file) async {
    final raf = await file.open();
    try {
      final bytes = await raf.read(12);
      if (bytes.length >= 3 &&
          bytes[0] == 0xff &&
          bytes[1] == 0xd8 &&
          bytes[2] == 0xff) {
        return 'jpg';
      }
      if (bytes.length >= 8 &&
          bytes[0] == 0x89 &&
          bytes[1] == 0x50 &&
          bytes[2] == 0x4e &&
          bytes[3] == 0x47) {
        return 'png';
      }
      if (bytes.length >= 12 &&
          String.fromCharCodes(bytes.sublist(0, 4)) == 'RIFF' &&
          String.fromCharCodes(bytes.sublist(8, 12)) == 'WEBP') {
        return 'webp';
      }
      return null;
    } finally {
      await raf.close();
    }
  }
}
