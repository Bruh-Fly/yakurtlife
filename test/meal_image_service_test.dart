import 'dart:io';

import 'package:calo_ai/models/meal_entry.dart';
import 'package:calo_ai/services/meal_image_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MealImageService', () {
    late Directory tempRoot;
    late Directory docsDir;
    late MealImageService service;

    setUp(() async {
      tempRoot = await Directory.systemTemp.createTemp('yakurtlife_img_test_');
      docsDir = Directory('${tempRoot.path}${Platform.pathSeparator}docs');
      await docsDir.create(recursive: true);
      service = MealImageService(documentsDirProvider: () async => docsDir);
    });

    tearDown(() async {
      if (await tempRoot.exists()) {
        await tempRoot.delete(recursive: true);
      }
    });

    test(
        'migrateLegacyMealImages copies existing temp images to meals/ once and preserves missing paths safely',
        () async {
      final legacyExisting =
          File('${tempRoot.path}${Platform.pathSeparator}legacy_food.jpg');
      await legacyExisting.writeAsBytes([1, 2, 3, 4, 5]);
      final legacyMissingPath =
          '${tempRoot.path}${Platform.pathSeparator}deleted_food.jpg';

      final meals = [
        MealEntry(
          id: 'm1',
          name: 'Cơm tấm',
          calories: 620,
          protein: 30,
          carbs: 75,
          fat: 20,
          serving: '1 đĩa',
          timestamp: DateTime(2026, 11, 25, 12),
          imagePath: legacyExisting.path,
          mealType: 'lunch',
        ),
        MealEntry(
          id: 'm2',
          name: 'Phở gà',
          calories: 430,
          protein: 28,
          carbs: 52,
          fat: 10,
          serving: '1 tô',
          timestamp: DateTime(2026, 11, 25, 8),
          imagePath: legacyMissingPath,
          mealType: 'breakfast',
        ),
      ];

      final firstRun = await service.migrateLegacyMealImages(meals);
      expect(firstRun.changed, isTrue);
      expect(firstRun.meals[0].imagePath, isNotNull);
      expect(firstRun.meals[0].imagePath, isNot(legacyExisting.path));
      expect(
        await service.isManagedMealImage(firstRun.meals[0].imagePath!),
        isTrue,
      );
      expect(await File(firstRun.meals[0].imagePath!).exists(), isTrue);
      // Missing legacy file must not crash and keeps original reference intact.
      expect(firstRun.meals[1].imagePath, legacyMissingPath);

      // Idempotent on second run.
      final secondRun = await service.migrateLegacyMealImages(firstRun.meals);
      expect(secondRun.changed, isFalse);
      expect(secondRun.meals[0].imagePath, firstRun.meals[0].imagePath);
    });

    test('deleteManagedImage only deletes files inside meals/', () async {
      final outsideFile =
          File('${tempRoot.path}${Platform.pathSeparator}outside.jpg');
      await outsideFile.writeAsBytes([9, 8, 7]);

      final persistedPath = await service.persistMealImage(outsideFile.path);
      expect(persistedPath, isNotNull);
      expect(await File(persistedPath!).exists(), isTrue);

      // Must ignore files outside meals/.
      await service.deleteManagedImage(outsideFile.path);
      expect(await outsideFile.exists(), isTrue);

      // Must delete managed files inside meals/.
      await service.deleteManagedImage(persistedPath);
      expect(await File(persistedPath).exists(), isFalse);
    });
  });
}
