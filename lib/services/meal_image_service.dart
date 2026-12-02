import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../models/meal_entry.dart';

class MealImageService {
  MealImageService({Future<Directory> Function()? documentsDirProvider})
      : _documentsDirProvider =
            documentsDirProvider ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _documentsDirProvider;
  final Random _random = Random();

  Future<Directory> _mealsDirectory() async {
    final root = await _documentsDirProvider();
    final dir = Directory('${root.path}${Platform.pathSeparator}meals');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<bool> isManagedMealImage(String path) async {
    if (kIsWeb || path.trim().isEmpty) {
      return false;
    }
    final mealsDir = await _mealsDirectory();
    final normalizedMeals = _normalizePath(mealsDir.path);
    final normalizedPath = _normalizePath(File(path).path);
    return normalizedPath
            .startsWith('$normalizedMeals${Platform.pathSeparator}') ||
        normalizedPath.startsWith('$normalizedMeals/');
  }

  Future<String?> persistMealImage(String sourcePath) async {
    if (kIsWeb || sourcePath.trim().isEmpty) {
      return null;
    }
    final source = File(sourcePath);
    if (!await source.exists()) {
      return null;
    }
    if (await isManagedMealImage(sourcePath)) {
      return sourcePath;
    }
    final dir = await _mealsDirectory();
    final ext = _extension(sourcePath);
    final destPath =
        '${dir.path}${Platform.pathSeparator}meal_${DateTime.now().microsecondsSinceEpoch}_${_random.nextInt(9999)}.$ext';
    final copied = await source.copy(destPath);
    if (await copied.exists() && await copied.length() > 0) {
      return copied.path;
    }
    return null;
  }

  Future<void> deleteManagedImage(String? path) async {
    if (kIsWeb || path == null || path.trim().isEmpty) {
      return;
    }
    try {
      if (!await isManagedMealImage(path)) {
        return;
      }
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Ignore file-system cleanup errors so meal deletion remains reliable.
    }
  }

  Future<({List<MealEntry> meals, bool changed})> migrateLegacyMealImages(
    List<MealEntry> meals,
  ) async {
    if (kIsWeb || meals.isEmpty) {
      return (meals: meals, changed: false);
    }
    var changed = false;
    final migrated = <MealEntry>[];
    for (final meal in meals) {
      final path = meal.imagePath;
      if (path == null || path.isEmpty || await isManagedMealImage(path)) {
        migrated.add(meal);
        continue;
      }
      try {
        final persisted = await persistMealImage(path);
        if (persisted != null && persisted != path) {
          migrated.add(meal.copyWith(imagePath: persisted));
          changed = true;
          continue;
        }
      } catch (_) {
        // Keep legacy reference intact if migration fails so no data is lost.
      }
      migrated.add(meal);
    }
    return (meals: migrated, changed: changed);
  }

  Future<void> cleanupOldShareFiles({
    Duration maxAge = const Duration(hours: 1),
  }) async {
    if (kIsWeb) {
      return;
    }
    try {
      final tempDir = await getTemporaryDirectory();
      final cutoff = DateTime.now().subtract(maxAge);
      await for (final entity in tempDir.list()) {
        if (entity is! File) {
          continue;
        }
        final name =
            entity.uri.pathSegments.isEmpty ? '' : entity.uri.pathSegments.last;
        if (!name.startsWith('caloai_share_') || !name.endsWith('.png')) {
          continue;
        }
        final modified = await entity.lastModified();
        if (modified.isBefore(cutoff)) {
          await entity.delete();
        }
      }
    } catch (_) {
      // Temporary share cleanup is best-effort.
    }
  }

  static String _extension(String path) {
    final dot = path.lastIndexOf('.');
    if (dot == -1 || dot == path.length - 1) {
      return 'jpg';
    }
    final ext = path.substring(dot + 1).toLowerCase();
    return const {'jpg', 'jpeg', 'png', 'webp'}.contains(ext) ? ext : 'jpg';
  }

  static String _normalizePath(String path) => path
      .replaceAll('\\', Platform.pathSeparator)
      .replaceAll('/', Platform.pathSeparator)
      .toLowerCase();
}
