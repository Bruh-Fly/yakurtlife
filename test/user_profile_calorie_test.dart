import 'package:calo_ai/models/user_profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UserProfile nutrition calculations', () {
    test(
        'enforces male safety floor (1500 kcal) on moderate weight-loss deficit',
        () {
      // BMR = 10*70 + 6.25*175 - 5*30 + 5 = 1648.75
      // Sedentary maintenance TDEE = 1648.75 * 1.2 = 1978.5 (~1979 kcal).
      // Subtracting a 500 kcal moderate deficit yields 1479 kcal, which falls
      // below the 1500 kcal male safety floor and must be clamped to 1500.
      final result = UserProfile.calculateCalorieTarget(
        sex: 'male',
        weight: 70,
        height: 175,
        age: 30,
        activity: 'sedentary',
        goal: 'lose_weight',
      );

      expect(result.maintenanceCalories, 1979);
      expect(result.calories, 1500);
      expect(result.hitSafetyFloor, isTrue);
      expect(result.clampedToMaintenance, isFalse);
    });

    test('converts goal calorie shares to macro grams', () {
      final macros = UserProfile.calculateMacros(2000, 'lose_weight');

      expect(macros['protein'], 175);
      expect(macros['carbs'], 175);
      expect(macros['fat'], closeTo(2000 * 0.30 / 9, 0.0001));
    });

    test('adjusts calorie targets by the selected rate while respecting floor',
        () {
      final gradual = UserProfile.calculateCalorieTarget(
        sex: 'male',
        weight: 70,
        height: 175,
        age: 30,
        activity: 'sedentary',
        goal: 'lose_weight',
        rate: 'slow',
      );
      // Fast rate (750 kcal deficit) from 1979 maintenance gives raw 1229 kcal;
      // the 1500 kcal male safety floor clamps it to 1500 and flags the UI.
      final faster = UserProfile.calculateCalorieTarget(
        sex: 'male',
        weight: 70,
        height: 175,
        age: 30,
        activity: 'sedentary',
        goal: 'lose_weight',
        rate: 'fast',
      );

      expect(gradual.calories, 1729);
      expect(gradual.hitSafetyFloor, isFalse);
      expect(faster.calories, 1500);
      expect(faster.hitSafetyFloor, isTrue);
    });

    test('enforces female safety floor (1200 kcal) for weight loss', () {
      final result = UserProfile.calculateCalorieTarget(
        sex: 'female',
        weight: 55,
        height: 160,
        age: 28,
        activity: 'light',
        goal: 'lose_weight',
        rate: 'fast',
      );

      expect(result.calories, 1200);
      expect(result.hitSafetyFloor, isTrue);
      expect(result.clampedToMaintenance, isFalse);
    });

    test('never exceeds maintenance calories for low-TDEE weight loss', () {
      // Very light, older sedentary female: BMR ~ 995, maintenance ~ 1194 < 1200.
      // Weight loss must be capped at maintenance (1194) rather than recommending
      // 1200 kcal (a surplus), while still flagging hitSafetyFloor & clampedToMaintenance.
      final result = UserProfile.calculateCalorieTarget(
        sex: 'female',
        weight: 42,
        height: 150,
        age: 70,
        activity: 'sedentary',
        goal: 'lose_weight',
        rate: 'moderate',
      );

      expect(result.calories, result.maintenanceCalories);
      expect(result.calories, lessThanOrEqualTo(result.floorCalories));
      expect(result.hitSafetyFloor, isTrue);
      expect(result.clampedToMaintenance, isTrue);
    });

    test('clamps extreme surplus at 6000 kcal ceiling', () {
      final result = UserProfile.calculateCalorieTarget(
        sex: 'male',
        weight: 200,
        height: 210,
        age: 22,
        activity: 'very_active',
        goal: 'gain_weight',
        rate: 'fast',
      );

      expect(result.calories, 6000);
      expect(result.clampedToCeiling, isTrue);
    });
  });
}
