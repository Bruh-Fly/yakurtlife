import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../models/meal_entry.dart';
import '../models/user_profile.dart';
import 'api_client.dart';
import 'api_exception.dart';
import 'app_database.dart';
import 'lifestyle_storage.dart';
import 'meal_image_service.dart';
import 'sync_queue_executor.dart';
import 'sync_queue_store.dart';

typedef ActiveAccountResolver = Future<String?> Function();
typedef BackoffStrategy = Duration Function(int attempt);
typedef NowProvider = DateTime Function();

class SyncQueueService extends ChangeNotifier {
  SyncQueueService({
    required AppDatabase db,
    required ApiClient api,
    MealImageService? imageService,
    ActiveAccountResolver? activeAccountResolver,
    BackoffStrategy? backoffStrategy,
    NowProvider? nowProvider,
    this.onDataChanged,
  })  : _api = api,
        _activeAccountResolver = activeAccountResolver,
        _backoffStrategy = backoffStrategy ?? defaultBackoff,
        _now = nowProvider ?? DateTime.now {
    final images = imageService ?? MealImageService();
    _store = SyncQueueStore(db: db, imageService: images, now: _now);
    _executor = SyncQueueExecutor(db: db, api: _api, imageService: images);
  }

  static const int maxAutoAttempts = 10;
  static const String guestUid = 'guest';

  final ApiClient _api;
  final ActiveAccountResolver? _activeAccountResolver;
  final BackoffStrategy _backoffStrategy;
  final NowProvider _now;
  late final SyncQueueStore _store;
  late final SyncQueueExecutor _executor;
  Future<void> Function()? onDataChanged;

  String? _activeAccountUid;
  bool _isSyncing = false;
  bool _isPausedForAuth = false;
  int _pendingCount = 0;
  List<SyncQueueRecord> _failedJobs = const [];
  Future<void>? _flushInFlight;

  String? get activeAccountUid => _activeAccountUid;
  bool get isSyncing => _isSyncing;
  bool get isPausedForAuth => _isPausedForAuth;
  int get pendingCount => _pendingCount;
  int get failedCount => _failedJobs.length;
  List<SyncQueueRecord> get failedJobs => List.unmodifiable(_failedJobs);
  bool get hasUnsyncedWork => _pendingCount > 0 || _failedJobs.isNotEmpty;

  bool get _canQueueForActiveAccount =>
      _activeAccountUid != null &&
      _activeAccountUid!.isNotEmpty &&
      _activeAccountUid != guestUid;

  static Duration defaultBackoff(int attempt) {
    final exp = math.pow(2, (attempt - 1).clamp(0, 12)).toInt();
    final seconds = math.min(5 * exp, 30 * 60);
    return Duration(seconds: seconds);
  }

  Future<void> setActiveAccount(String? uid) async {
    final normalized = (uid == null || uid.trim().isEmpty) ? null : uid.trim();
    _activeAccountUid = normalized;
    _isPausedForAuth = false;
    await refreshStatus();
  }

  /// Pauses automatic sync when token refresh fails with an unrecoverable 401
  /// while keeping all pending DB jobs and local pending rows intact.
  void pauseForAuthExpired() {
    _isPausedForAuth = true;
    notifyListeners();
  }

  Future<void> onSignOut() async {
    _activeAccountUid = null;
    _isPausedForAuth = false;
    _pendingCount = 0;
    _failedJobs = const [];
    notifyListeners();
  }

  /// Removes all queued sync jobs for the active account (used only for
  /// destructive account reset / account deletion).
  Future<void> clearActiveAccountJobs() async {
    final uid = _activeAccountUid;
    if (uid != null && uid.isNotEmpty) {
      await _store.deleteJobsForAccount(uid);
    }
    await onSignOut();
  }

  Future<void> refreshStatus() async {
    final uid = _activeAccountUid;
    if (uid == null || uid == guestUid) {
      _pendingCount = 0;
      _failedJobs = const [];
      notifyListeners();
      return;
    }
    final jobs = await _store.listForAccount(uid);
    _pendingCount = jobs.where((j) => j.status == 'pending').length;
    _failedJobs = jobs.where((j) => j.status == 'failed_permanent').toList();
    notifyListeners();
  }

  // ── Enqueue operations with strict guards & coalescing ─────────

  Future<bool> enqueueMealCreate(MealEntry meal, {String? clientId}) async {
    if (!_canQueueForActiveAccount) {
      return false;
    }
    await _store.insertMealCreate(
      uid: _activeAccountUid!,
      meal: meal,
      clientId: clientId ?? meal.id,
    );
    await refreshStatus();
    return true;
  }

  Future<bool> enqueueMealUpdate(MealEntry meal) async {
    if (!_canQueueForActiveAccount) {
      return false;
    }
    await _store.upsertMealUpdate(uid: _activeAccountUid!, meal: meal);
    await refreshStatus();
    return true;
  }

  Future<bool> enqueueMealDelete(MealEntry meal) async {
    if (!_canQueueForActiveAccount) {
      return false;
    }
    await _store.upsertMealDelete(uid: _activeAccountUid!, meal: meal);
    await refreshStatus();
    return true;
  }

  /// Enqueues a dated non-legacy weight entry. Legacy (`isLegacy == true` or
  /// `recordedOn == null`) and guest weights are strictly ignored.
  Future<bool> enqueueWeightCreate(WeightRecordEntry entry) async {
    if (!_canQueueForActiveAccount ||
        entry.isLegacy ||
        entry.recordedOn == null) {
      return false;
    }
    await _store.insertWeightCreate(uid: _activeAccountUid!, entry: entry);
    await refreshStatus();
    return true;
  }

  Future<bool> enqueueNutritionGoalsUpdate({
    required int calories,
    required double protein,
    required double carbs,
    required double fat,
  }) async {
    if (!_canQueueForActiveAccount) {
      return false;
    }
    await _store.upsertSingleton(
      uid: _activeAccountUid!,
      entityType: 'nutrition_goals',
      entityId: 'goals',
      payload: {
        'daily_calories': calories,
        'protein_goal': protein,
        'carbs_goal': carbs,
        'fat_goal': fat,
      },
    );
    await refreshStatus();
    return true;
  }

  Future<bool> enqueueProfileUpdate(UserProfile profile) async {
    if (!_canQueueForActiveAccount) {
      return false;
    }
    await _store.upsertSingleton(
      uid: _activeAccountUid!,
      entityType: 'profile',
      entityId: 'profile',
      payload: profile.toJson(),
    );
    await refreshStatus();
    return true;
  }

  // ── Single-flight flush ────────────────────────────────────────

  Future<void> flush({bool forceDue = false}) {
    final inFlight = _flushInFlight;
    if (inFlight != null) {
      return inFlight;
    }
    final future = _runFlush(forceDue: forceDue);
    _flushInFlight = future;
    return future.whenComplete(() {
      if (identical(_flushInFlight, future)) {
        _flushInFlight = null;
      }
    });
  }

  Future<void> _runFlush({required bool forceDue}) async {
    if (!_canQueueForActiveAccount || _isPausedForAuth) {
      return;
    }
    final uid = _activeAccountUid!;
    if (!await _isTokenOwnedBy(uid)) {
      return;
    }

    _isSyncing = true;
    notifyListeners();
    var anyMutated = false;

    try {
      final jobs = await _store.listPendingForAccount(uid);
      for (final job in jobs) {
        if (_activeAccountUid != uid ||
            _isPausedForAuth ||
            !await _isTokenOwnedBy(uid)) {
          break;
        }
        if (!forceDue) {
          if (job.attempts >= maxAutoAttempts) {
            continue;
          }
          final nextRetry = job.nextRetryAt;
          if (nextRetry != null && nextRetry.isAfter(_now())) {
            continue;
          }
        }

        try {
          await _executor.execute(job);
          await _store.deleteJob(job.id);
          anyMutated = true;
        } on ApiException catch (error) {
          if (error.code == 'unauthorized' || error.statusCode == 401) {
            _isPausedForAuth = true;
            break;
          }
          if (error.statusCode == 400 || error.statusCode == 422) {
            await _store.markPermanentFailure(job, error);
            anyMutated = true;
            continue;
          }
          await _store.scheduleRetry(
            job: job,
            delay: _backoffStrategy(job.attempts + 1),
            error: error.debugMessage ?? error.code,
          );
          if (error.code == 'network' || error.code == 'timeout') {
            break;
          }
        } catch (error) {
          await _store.scheduleRetry(
            job: job,
            delay: _backoffStrategy(job.attempts + 1),
            error: error.toString(),
          );
          break;
        }
      }
    } finally {
      _isSyncing = false;
      await refreshStatus();
      if (anyMutated) {
        await onDataChanged?.call();
      }
    }
  }

  Future<bool> _isTokenOwnedBy(String expectedUid) async {
    if (_activeAccountUid != expectedUid || expectedUid == guestUid) {
      return false;
    }
    if (!await _api.hasStoredSession()) {
      return false;
    }
    final resolver = _activeAccountResolver;
    if (resolver != null) {
      final actualUid = await resolver();
      if (actualUid != expectedUid) {
        return false;
      }
    }
    return true;
  }

  // ── Manual recovery for failed_permanent jobs ──────────────────

  Future<void> retryJob(int jobId) async {
    final uid = _activeAccountUid;
    if (uid == null || uid == guestUid) {
      return;
    }
    final ok = await _store.resetJobForRetry(uid: uid, jobId: jobId);
    if (!ok) {
      return;
    }
    _isPausedForAuth = false;
    await refreshStatus();
    await onDataChanged?.call();
    await flush(forceDue: true);
  }

  Future<void> discardJob(int jobId) async {
    final uid = _activeAccountUid;
    if (uid == null || uid == guestUid) {
      return;
    }
    final ok = await _store.discardJob(uid: uid, jobId: jobId);
    if (!ok) {
      return;
    }
    await refreshStatus();
    await onDataChanged?.call();
  }
}
