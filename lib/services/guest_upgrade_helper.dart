import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/user_profile.dart';
import '../providers/app_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../screens/settings/settings_detail_screen.dart';
import 'app_database.dart';
import 'auth_service.dart';
import 'guest_merge_service.dart';
import 'sync_queue_service.dart';

class GuestUpgradeOutcome {
  const GuestUpgradeOutcome({
    required this.succeeded,
    this.usedServerProfileOverGuest = false,
    this.mergeResult = const GuestMergeResult.skipped(),
    this.activeProfile,
    this.error,
  });

  final bool succeeded;
  final bool usedServerProfileOverGuest;
  final GuestMergeResult mergeResult;
  final UserProfile? activeProfile;
  final Object? error;
}

class GuestUpgradeHelper {
  GuestUpgradeHelper._();

  /// Enters Guest mode locally with zero backend API calls or sync queue jobs.
  static Future<void> enterGuestSession({
    required UserProfile profile,
    required AuthService auth,
    required AppProvider app,
    required LifestyleProvider life,
    required SyncQueueService? syncQueue,
  }) async {
    final guestProfile = UserProfile(
      uid: AuthService.guestUid,
      name: profile.name,
      firstName: profile.firstName,
      lastName: profile.lastName,
      city: profile.city,
      birthDate: profile.birthDate,
      foodCountry: profile.foodCountry,
      unitSystem: profile.unitSystem,
      stepsGoal: profile.stepsGoal,
      goal: profile.goal,
      rate: profile.rate,
      sex: profile.sex,
      age: profile.age,
      height: profile.height,
      weight: profile.weight,
      targetWeight: profile.targetWeight,
      activity: profile.activity,
      diet: profile.diet,
      mealsPerDay: profile.mealsPerDay,
      exercise: profile.exercise,
      sleep: profile.sleep,
      dailyCalories: profile.dailyCalories,
      proteinGoal: profile.proteinGoal,
      carbsGoal: profile.carbsGoal,
      fatGoal: profile.fatGoal,
      email: '',
      createdAt: profile.createdAt,
    );
    await auth.enterGuestMode(guestProfile);
    await syncQueue?.onSignOut();
    await app.setAccountUid(AuthService.guestUid);
    await life.setAccountUid(AuthService.guestUid);
    await life.configureMeasurements(
      weight: guestProfile.weight,
      targetWeight: guestProfile.targetWeight,
      height: guestProfile.height,
      age: guestProfile.age,
      sex: guestProfile.sex,
      activity: guestProfile.activity,
      goal: guestProfile.goal,
      rate: guestProfile.rate,
    );
    await life.setStepGoal(guestProfile.stepsGoal);
    await app.updateCalorieGoal(
      guestProfile.dailyCalories,
      syncToBackend: false,
    );
    await app.updateMacroGoals(
      protein: guestProfile.proteinGoal,
      carbs: guestProfile.carbsGoal,
      fat: guestProfile.fatGoal,
      syncToBackend: false,
    );
  }

  /// Applies an authenticated profile across providers and starts backend sync.
  static Future<void> applySignedInProfile({
    required UserProfile profile,
    required AuthService auth,
    required AppProvider app,
    required LifestyleProvider life,
    required SyncQueueService? syncQueue,
  }) async {
    await auth.exitGuestMode(clearProfile: false);
    await app.setAccountUid(profile.uid);
    await life.setAccountUid(profile.uid);
    await syncQueue?.setActiveAccount(profile.uid);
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
    await app.updateCalorieGoal(
      profile.dailyCalories,
      syncToBackend: false,
    );
    await app.updateMacroGoals(
      protein: profile.proteinGoal,
      carbs: profile.carbsGoal,
      fat: profile.fatGoal,
      syncToBackend: false,
    );
    await app.loadAccountDataFromBackend();
    await life.refreshWeightsFromBackend();
  }

  /// Atomically merges Guest Drift data into [targetUid] and reconciles
  /// server vs Guest profile (existing server profile always wins).
  static Future<GuestUpgradeOutcome> completeGuestUpgrade({
    required String targetUid,
    required String? email,
    required String? photoUrl,
    required bool isGuestMode,
    required AppDatabase? db,
    required AuthService auth,
    required AppProvider app,
    required LifestyleProvider life,
    required SyncQueueService? syncQueue,
    String fallbackGuestName = 'Guest',
    GuestMergeService mergeService = const GuestMergeService(),
    bool triggerBackgroundSync = true,
  }) async {
    try {
      final guestProfile = await auth.loadGuestProfile();
      final serverProfile = await auth.loadProfile();

      var mergeResult = const GuestMergeResult.skipped();
      if (db != null && isGuestMode) {
        mergeResult = await mergeService.mergeGuestIntoAccount(
          db: db,
          targetUid: targetUid,
          isGuestMode: isGuestMode,
        );
      }

      late final UserProfile activeProfile;
      var usedServerProfileOverGuest = false;
      if (serverProfile != null) {
        activeProfile = serverProfile;
        usedServerProfileOverGuest = guestProfile != null;
      } else {
        final base = guestProfile ??
            AuthService.buildDefaultGuestProfile(
              defaultName: fallbackGuestName,
            );
        activeProfile = UserProfile(
          uid: targetUid,
          name: base.name,
          firstName: base.firstName,
          lastName: base.lastName,
          city: base.city,
          birthDate: base.birthDate,
          foodCountry: base.foodCountry,
          unitSystem: base.unitSystem,
          stepsGoal: base.stepsGoal,
          goal: base.goal,
          rate: base.rate,
          sex: base.sex,
          age: base.age,
          height: base.height,
          weight: base.weight,
          targetWeight: base.targetWeight,
          activity: base.activity,
          diet: base.diet,
          mealsPerDay: base.mealsPerDay,
          exercise: base.exercise,
          sleep: base.sleep,
          dailyCalories: base.dailyCalories,
          proteinGoal: base.proteinGoal,
          carbsGoal: base.carbsGoal,
          fatGoal: base.fatGoal,
          email: email ?? '',
          photoUrl: photoUrl ?? base.photoUrl,
          createdAt: base.createdAt,
        );
        await auth.saveProfile(activeProfile);
      }

      await auth.exitGuestMode(clearProfile: true);
      await app.setAccountUid(targetUid);
      await life.setAccountUid(targetUid);
      await syncQueue?.setActiveAccount(targetUid);
      await life.configureMeasurements(
        weight: activeProfile.weight,
        targetWeight: activeProfile.targetWeight,
        height: activeProfile.height,
        age: activeProfile.age,
        sex: activeProfile.sex,
        activity: activeProfile.activity,
        goal: activeProfile.goal,
        rate: activeProfile.rate,
      );
      await life.setStepGoal(activeProfile.stepsGoal);
      await app.updateCalorieGoal(
        activeProfile.dailyCalories,
        syncToBackend: false,
      );
      await app.updateMacroGoals(
        protein: activeProfile.proteinGoal,
        carbs: activeProfile.carbsGoal,
        fat: activeProfile.fatGoal,
        syncToBackend: false,
      );

      if (triggerBackgroundSync) {
        unawaited(syncQueue?.flush(forceDue: true));
        unawaited(app.loadAccountDataFromBackend());
        unawaited(life.refreshWeightsFromBackend());
      }

      return GuestUpgradeOutcome(
        succeeded: true,
        usedServerProfileOverGuest: usedServerProfileOverGuest,
        mergeResult: mergeResult,
        activeProfile: activeProfile,
      );
    } catch (error) {
      return GuestUpgradeOutcome(succeeded: false, error: error);
    }
  }

  /// Signs in with Google from Guest mode, atomically merges Guest data into
  /// the signed-in account, and notifies the user cleanly.
  static Future<bool> upgradeGuestWithGoogleSignIn(BuildContext context) async {
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final db = context.read<AppDatabase?>();
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final account = await auth.signInWithGoogle();
    if (account == null) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.signInFailed),
          duration: const Duration(seconds: 5),
        ),
      );
      return false;
    }

    final outcome = await completeGuestUpgrade(
      targetUid: account.id,
      email: account.email,
      photoUrl: account.photoUrl,
      isGuestMode: app.isGuestMode,
      db: db,
      auth: auth,
      app: app,
      life: life,
      syncQueue: syncQueue,
      fallbackGuestName: l10n.guestDefaultName,
    );

    if (!outcome.succeeded) {
      // Preserve clean Guest state if atomic merge failed.
      await auth.signOut();
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.guestMergeFailed),
          duration: const Duration(seconds: 6),
        ),
      );
      return false;
    }

    if (outcome.usedServerProfileOverGuest) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.guestMergedServerProfileKept),
          duration: const Duration(seconds: 8),
          action: SnackBarAction(
            label: l10n.guestOpenProfileSettings,
            onPressed: () {
              navigator.push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const SettingsDetailScreen(section: 'Profile'),
                ),
              );
            },
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.guestMergedSuccess),
          duration: const Duration(seconds: 5),
        ),
      );
    }
    return true;
  }
}
