import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import 'api_client.dart';
import 'api_exception.dart';

class StartupSession {
  const StartupSession({required this.profile, required this.isGuest});

  final UserProfile? profile;
  final bool isGuest;

  bool get hasSession => profile != null;
}

class AuthService {
  static final AuthService _i = AuthService._();
  factory AuthService() => _i;
  AuthService._() : _api = ApiClient();

  @visibleForTesting
  AuthService.forTesting({required ApiClient api}) : _api = api;

  static const String guestUid = 'guest';

  static const _googleServerClientId =
      String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');
  final _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    serverClientId:
        _googleServerClientId.isEmpty ? null : _googleServerClientId,
  );
  final ApiClient _api;
  String? lastSignInError;

  static const _profileKey = 'user_profile';
  static const _onboardedKey = 'onboarding_done';
  static const _guestModeKey = 'yakurtlife_guest_mode';
  static const _guestProfileKey = 'yakurtlife_guest_profile';

  // ── Google Sign-in ─────────────────────────────────────────────
  Future<GoogleSignInAccount?> signInWithGoogle() async {
    lastSignInError = null;
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) {
        lastSignInError =
            'Google sign-in was cancelled or returned no account.';
        return null;
      }
      final idToken = (await account.authentication).idToken;
      if (idToken == null) {
        lastSignInError =
            'Google did not return an ID token. Check the Web OAuth client ID and Android SHA-1 configuration.';
        return null;
      }
      await _api.signInWithGoogle(idToken);
      return account;
    } catch (error, stackTrace) {
      lastSignInError = error.toString();
      debugPrint('Google sign-in failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  Future<void> signOut() async {
    await _api.signOut();
    await _googleSignIn.signOut();
    // Keep the account-matched cache; it is never treated as authentication.
  }

  Future<void> deleteAccount() async {
    // Preserve the signed-in session if the server cannot complete deletion.
    await _api.deleteAccount();
    await _googleSignIn.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileKey);
    await prefs.remove(_onboardedKey);
  }

  Future<void> clearCachedProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileKey);
    await prefs.remove(_onboardedKey);
  }

  Future<GoogleSignInAccount?> get currentUser async {
    return _googleSignIn.currentUser ?? await _googleSignIn.signInSilently();
  }

  // ── Profile Storage (local) ────────────────────────────────────
  Future<void> cacheProfileLocally(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));
    await prefs.setBool(_onboardedKey, true);
  }

  Future<void> saveProfile(UserProfile profile) async {
    await _api.saveProfile(profile);
    await cacheProfileLocally(profile);
  }

  Future<UserProfile?> loadProfile() async {
    try {
      final remoteProfile = await _api.loadProfile();
      if (remoteProfile != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_profileKey, jsonEncode(remoteProfile.toJson()));
        await prefs.setBool(_onboardedKey, true);
      }
      return remoteProfile;
    } catch (error) {
      // A cached profile is not authentication; require a valid backend session.
      lastSignInError = ApiException.userMessageFor(error);
      return null;
    }
  }

  /// Reads cached display/profile data only when a secure backend session exists.
  /// Protected API calls still validate or refresh that session server-side.
  Future<UserProfile?> loadCachedProfileForSession() async {
    if (!await _api.hasStoredSession()) return null;
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_profileKey);
    if (json == null) return null;
    try {
      return UserProfile.fromJson(jsonDecode(json) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<bool> isOnboarded() async {
    return await loadProfile() != null;
  }

  // ── Guest Mode Storage (isolated from signed-in user_profile) ──
  Future<bool> isGuestMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_guestModeKey) ?? false;
  }

  Future<UserProfile?> loadGuestProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_guestProfileKey);
    if (raw == null) {
      return null;
    }
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> enterGuestMode(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_guestModeKey, true);
    await prefs.setString(_guestProfileKey, jsonEncode(profile.toJson()));
  }

  Future<void> saveGuestProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_guestProfileKey, jsonEncode(profile.toJson()));
  }

  Future<void> exitGuestMode({bool clearProfile = true}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_guestModeKey, false);
    if (clearProfile) {
      await prefs.remove(_guestProfileKey);
    }
  }

  /// Resolves the startup session safely:
  /// 1. Signed-in session with cached profile ALWAYS wins (existing users are
  ///    never sent back to onboarding and their profile is never overwritten).
  /// 2. Otherwise, active Guest mode with a saved Guest profile opens directly
  ///    into MainScreen in Guest mode.
  /// 3. Otherwise, the user starts at WelcomeScreen.
  Future<StartupSession> resolveStartupSession() async {
    final signedIn = await loadCachedProfileForSession();
    if (signedIn != null) {
      return StartupSession(profile: signedIn, isGuest: false);
    }
    if (await isGuestMode()) {
      final guestProfile = await loadGuestProfile();
      if (guestProfile != null) {
        return StartupSession(profile: guestProfile, isGuest: true);
      }
    }
    return const StartupSession(profile: null, isGuest: false);
  }

  static UserProfile buildDefaultGuestProfile({required String defaultName}) {
    const sex = 'female';
    const weight = 60.0;
    const height = 165.0;
    const age = 28;
    const activity = 'light';
    const goal = 'eat_healthier';
    const rate = 'moderate';
    final target = UserProfile.calculateCalorieTarget(
      sex: sex,
      weight: weight,
      height: height,
      age: age,
      activity: activity,
      goal: goal,
      rate: rate,
    );
    final macros = UserProfile.calculateMacros(target.calories, goal);
    return UserProfile(
      uid: guestUid,
      name: defaultName,
      goal: goal,
      rate: rate,
      sex: sex,
      age: age,
      height: height,
      weight: weight,
      targetWeight: weight,
      activity: activity,
      diet: 'none',
      mealsPerDay: 3,
      exercise: 'never',
      sleep: '7_8',
      dailyCalories: target.calories,
      proteinGoal: macros['protein']!,
      carbsGoal: macros['carbs']!,
      fatGoal: macros['fat']!,
      email: '',
      createdAt: DateTime.now(),
    );
  }

  // ── Already-have-account: sign in + load existing profile ──────
  Future<UserProfile?> signInExisting() async {
    // Clear Google's cached account selection so Android presents the chooser.
    await _googleSignIn.signOut();
    final account = await signInWithGoogle();
    if (account == null) return null;
    final remote = await loadProfile();
    if (remote != null) return remote;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileKey);
    if (raw != null) {
      try {
        final cached =
            UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
        if (cached.uid == account.id) return cached;
      } catch (_) {}
    }
    lastSignInError ??=
        'Đã đăng nhập Google nhưng backend chưa tìm thấy hồ sơ của tài khoản này.';
    return null;
  }
}
