import 'package:calo_ai/models/user_profile.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('LifestyleProvider', () {
    test('setFastGoalHours updates schedule without starting the timer',
        () async {
      final life = LifestyleProvider();
      await life.init();

      expect(life.fastStartedAt, isNull);
      await life.setFastGoalHours(18);

      expect(life.fastGoalHours, 18);
      expect(life.fastStartedAt, isNull);

      await life.startFast();
      expect(life.fastStartedAt, isNotNull);
    });

    test('recalculatedCalorieTarget delegates to UserProfile.calculateTDEE',
        () async {
      final life = LifestyleProvider();
      await life.init();
      await life.configureMeasurements(
        weight: 62,
        targetWeight: 56,
        height: 162,
        age: 32,
        sex: 'female',
        activity: 'sedentary',
        goal: 'lose_weight',
        rate: 'moderate',
      );

      final expected = UserProfile.calculateTDEE(
        sex: 'female',
        weight: 62,
        height: 162,
        age: 32,
        activity: 'sedentary',
        goal: 'lose_weight',
        rate: 'moderate',
      );

      expect(life.recalculatedCalorieTarget, expected);
    });
  });
}
