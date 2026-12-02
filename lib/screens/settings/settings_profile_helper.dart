import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/api_exception.dart';
import '../../services/auth_service.dart';
import '../../services/sync_queue_service.dart';

class SettingsProfileHelper {
  SettingsProfileHelper._();

  static const List<String> fallbackCountries = [
    'Vietnamese',
    'American',
    'British',
    'Chinese',
    'French',
    'Indian',
    'Italian',
    'Japanese',
    'Mexican',
    'Thai',
  ];

  static double parseNumber(String value, double fallback) =>
      double.tryParse(value.replaceAll(',', '.')) ?? fallback;

  static double toDisplayHeight(double cm, String units) =>
      units == 'imperial' && cm != 0 ? cm / 2.54 : cm;

  static double toDisplayWeight(double kg, String units) =>
      units == 'imperial' && kg != 0 ? kg / 0.453592 : kg;

  static int ageFromDate(DateTime date) {
    final now = DateTime.now();
    final hadBirthday = now.month > date.month ||
        (now.month == date.month && now.day >= date.day);
    return now.year - date.year - (hadBirthday ? 0 : 1);
  }

  static void fillControllers(
    UserProfile value, {
    required TextEditingController firstName,
    required TextEditingController lastName,
    required TextEditingController city,
    required TextEditingController height,
    required TextEditingController weight,
    required TextEditingController targetWeight,
    required TextEditingController calories,
    required TextEditingController protein,
    required TextEditingController carbs,
    required TextEditingController fat,
    required TextEditingController steps,
  }) {
    firstName.text = value.firstName;
    lastName.text = value.lastName;
    city.text = value.city;
    height.text = value.height == 0
        ? ''
        : toDisplayHeight(value.height, value.unitSystem).toStringAsFixed(0);
    weight.text = value.weight == 0
        ? ''
        : toDisplayWeight(value.weight, value.unitSystem).toStringAsFixed(1);
    targetWeight.text = value.targetWeight == 0
        ? ''
        : toDisplayWeight(value.targetWeight, value.unitSystem)
            .toStringAsFixed(1);
    calories.text = '${value.dailyCalories}';
    protein.text = '${value.proteinGoal.round()}';
    carbs.text = '${value.carbsGoal.round()}';
    fat.text = '${value.fatGoal.round()}';
    steps.text = '${value.stepsGoal}';
  }

  static void convertUnitControllers({
    required String targetSystem,
    required TextEditingController height,
    required TextEditingController weight,
    required TextEditingController targetWeight,
  }) {
    final toImp = targetSystem == 'imperial';
    final h = double.tryParse(height.text.replaceAll(',', '.'));
    final w = double.tryParse(weight.text.replaceAll(',', '.'));
    final t = double.tryParse(targetWeight.text.replaceAll(',', '.'));
    if (h != null) {
      height.text = (toImp ? h / 2.54 : h * 2.54).toStringAsFixed(1);
    }
    if (w != null) {
      weight.text = (toImp ? w / 0.453592 : w * 0.453592).toStringAsFixed(1);
    }
    if (t != null) {
      targetWeight.text =
          (toImp ? t / 0.453592 : t * 0.453592).toStringAsFixed(1);
    }
  }

  static UserProfile buildUpdatedProfile({
    required UserProfile current,
    required String firstName,
    required String lastName,
    required String city,
    required DateTime? birthDate,
    required String country,
    required String units,
    required String goal,
    required String weeklyGoal,
    required String sex,
    required String activity,
    required String diet,
    required String heightText,
    required String weightText,
    required String targetWeightText,
    required String caloriesText,
    required String stepsText,
    required String proteinText,
    required String carbsText,
    required String fatText,
  }) {
    final height = parseNumber(
          heightText,
          toDisplayHeight(current.height, units),
        ) *
        (units == 'imperial' ? 2.54 : 1.0);
    final weight = parseNumber(
          weightText,
          toDisplayWeight(current.weight, units),
        ) *
        (units == 'imperial' ? 0.453592 : 1.0);
    final target = parseNumber(
          targetWeightText,
          toDisplayWeight(current.targetWeight, units),
        ) *
        (units == 'imperial' ? 0.453592 : 1.0);
    final fullName = '${firstName.trim()} ${lastName.trim()}'.trim();
    return UserProfile(
      uid: current.uid,
      name: fullName.isEmpty ? current.name : fullName,
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      city: city.trim(),
      birthDate: birthDate,
      foodCountry: country,
      unitSystem: units,
      stepsGoal:
          (int.tryParse(stepsText) ?? current.stepsGoal).clamp(1000, 50000),
      goal: goal,
      rate: weeklyGoal,
      sex: sex,
      age: birthDate == null ? current.age : ageFromDate(birthDate),
      height: height,
      weight: weight,
      targetWeight: target,
      activity: activity,
      diet: diet,
      mealsPerDay: current.mealsPerDay,
      exercise: current.exercise,
      sleep: current.sleep,
      dailyCalories: int.tryParse(caloriesText) ?? current.dailyCalories,
      proteinGoal: parseNumber(proteinText, current.proteinGoal),
      carbsGoal: parseNumber(carbsText, current.carbsGoal),
      fatGoal: parseNumber(fatText, current.fatGoal),
      email: current.email,
      photoUrl: current.photoUrl,
      createdAt: current.createdAt,
    );
  }

  static Future<void> persistProfile({
    required BuildContext context,
    required UserProfile profile,
  }) async {
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    if (app.isGuestMode) {
      await auth.saveGuestProfile(profile);
    } else {
      try {
        await auth.saveProfile(profile);
      } on ApiException catch (error) {
        final isTransient = error.code == 'network' ||
            error.code == 'timeout' ||
            error.code == 'server' ||
            error.code == 'rate_limited';
        if (isTransient && syncQueue != null) {
          await auth.cacheProfileLocally(profile);
          await syncQueue.enqueueProfileUpdate(profile);
        } else {
          rethrow;
        }
      }
    }
    await app.updateCalorieGoal(
      profile.dailyCalories,
      syncToBackend: !app.isGuestMode,
    );
    await app.updateMacroGoals(
      protein: profile.proteinGoal,
      carbs: profile.carbsGoal,
      fat: profile.fatGoal,
      syncToBackend: !app.isGuestMode,
    );
    await life.configureMeasurements(
      weight: profile.weight,
      targetWeight: profile.targetWeight,
      height: profile.height,
      age: profile.age,
      sex: profile.sex,
      activity: profile.activity,
      goal: profile.goal,
      rate: profile.rate,
    );
    await life.setStepGoal(profile.stepsGoal);
  }

  static Future<UserProfile?> pickAndSaveAvatar({
    required AuthService auth,
    required ImagePicker picker,
    required UserProfile? current,
    bool isGuestMode = false,
  }) async {
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 78,
      maxWidth: 512,
      maxHeight: 512,
    );
    if (picked == null) {
      return null;
    }
    final bytes = await FlutterImageCompress.compressWithFile(
      picked.path,
      minWidth: 384,
      minHeight: 384,
      quality: 68,
      format: CompressFormat.jpeg,
    );
    if (bytes == null || bytes.length > 150000) {
      throw Exception('Image must be smaller than 150 KB.');
    }
    if (current == null) {
      throw Exception('Profile is not available.');
    }
    final updated = UserProfile.fromJson({
      ...current.toJson(),
      'photoUrl': 'data:image/jpeg;base64,${base64Encode(bytes)}',
    });
    if (isGuestMode) {
      await auth.saveGuestProfile(updated);
    } else {
      await auth.saveProfile(updated);
    }
    return updated;
  }
}
