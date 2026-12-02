import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../l10n/l10n.dart';
import 'reminder_schedule.dart';

enum ReminderPermissionStatus { granted, denied, permanentlyDenied }

class ReminderService {
  ReminderService({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const _channelId = 'yakurtlife_meal_reminders';
  static const _lastSignatureKey = 'yakurtlife_reminders_schedule_signature';

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;
  static bool _tzInitialized = false;

  bool get _isSupportedPlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  Future<void> init() async {
    if (!_tzInitialized) {
      tz_data.initializeTimeZones();
      _tzInitialized = true;
    }
    _refreshLocalTimezone();
    if (!_isSupportedPlatform || _initialized) {
      return;
    }
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await _plugin.initialize(settings: settings);
    _initialized = true;
  }

  tz.Location _refreshLocalTimezone() {
    final location =
        ReminderScheduleCalculator.resolveLocalLocation(DateTime.now());
    tz.setLocalLocation(location);
    return location;
  }

  Future<ReminderPermissionStatus> checkPermission() async {
    if (!_isSupportedPlatform) {
      return ReminderPermissionStatus.denied;
    }
    final status = await Permission.notification.status;
    return _mapPermission(status);
  }

  Future<ReminderPermissionStatus> requestPermission() async {
    if (!_isSupportedPlatform) {
      return ReminderPermissionStatus.denied;
    }
    await init();
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      final allowed = await ios?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      if (allowed == true) {
        return ReminderPermissionStatus.granted;
      }
    }
    final status = await Permission.notification.request();
    return _mapPermission(status);
  }

  ReminderPermissionStatus _mapPermission(PermissionStatus status) {
    if (status.isGranted || status.isProvisional) {
      return ReminderPermissionStatus.granted;
    }
    if (status.isPermanentlyDenied || status.isRestricted) {
      return ReminderPermissionStatus.permanentlyDenied;
    }
    return ReminderPermissionStatus.denied;
  }

  Future<ReminderSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return ReminderSettings(
      enabled: prefs.getBool(ReminderSettings.masterPrefKey) ?? false,
      breakfast: prefs.getBool(ReminderMealSlot.breakfast.prefKey) ?? true,
      lunch: prefs.getBool(ReminderMealSlot.lunch.prefKey) ?? true,
      dinner: prefs.getBool(ReminderMealSlot.dinner.prefKey) ?? true,
    );
  }

  Future<void> saveSettings(ReminderSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(ReminderSettings.masterPrefKey, settings.enabled);
    await prefs.setBool(
      ReminderMealSlot.breakfast.prefKey,
      settings.breakfast,
    );
    await prefs.setBool(ReminderMealSlot.lunch.prefKey, settings.lunch);
    await prefs.setBool(ReminderMealSlot.dinner.prefKey, settings.dinner);
  }

  Future<void> cancelAll() async {
    if (!_isSupportedPlatform) {
      return;
    }
    await init();
    for (final slot in ReminderMealSlot.values) {
      await _plugin.cancel(id: slot.id);
    }
  }

  Future<void> applySchedule({
    required ReminderSettings settings,
    required AppLocalizations l10n,
  }) async {
    await saveSettings(settings);
    if (!_isSupportedPlatform) {
      return;
    }
    await init();
    final location = _refreshLocalTimezone();
    final now = tz.TZDateTime.now(location);
    final plan = ReminderScheduleCalculator.buildPlan(
      settings: settings,
      now: now,
      location: location,
    );

    for (final id in plan.toCancelIds) {
      await _plugin.cancel(id: id);
    }

    if (plan.toSchedule.isEmpty) {
      return;
    }

    final permission = await checkPermission();
    if (permission != ReminderPermissionStatus.granted) {
      return;
    }

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        l10n.reminderChannelName,
        channelDescription: l10n.reminderChannelDesc,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
      iOS: const DarwinNotificationDetails(),
    );

    for (final item in plan.toSchedule) {
      final content = _localizedContent(l10n, item.slot);
      await _plugin.zonedSchedule(
        id: item.id,
        title: content.title,
        body: content.body,
        scheduledDate: item.scheduledAt,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: item.slot.name,
      );
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastSignatureKey, _currentSignature(l10n));
  }

  /// Reschedules active reminders if the device timezone or app locale changed
  /// (e.g. after traveling across timezones or switching language in Settings).
  Future<void> rescheduleIfNeeded({
    required String languageCode,
    bool force = false,
  }) async {
    if (!_isSupportedPlatform) {
      return;
    }
    final settings = await loadSettings();
    if (!settings.enabled) {
      return;
    }
    final l10n = lookupAppLocalizations(Locale(languageCode));
    final prefs = await SharedPreferences.getInstance();
    final signature = _currentSignature(l10n);
    if (!force && prefs.getString(_lastSignatureKey) == signature) {
      return;
    }
    await applySchedule(settings: settings, l10n: l10n);
  }

  String _currentSignature(AppLocalizations l10n) {
    final now = DateTime.now();
    return '${now.timeZoneOffset.inMinutes}:${now.timeZoneName}:${l10n.localeName}';
  }

  ({String title, String body}) _localizedContent(
    AppLocalizations l10n,
    ReminderMealSlot slot,
  ) =>
      switch (slot) {
        ReminderMealSlot.breakfast => (
            title: l10n.reminderBreakfastTitle,
            body: l10n.reminderBreakfastBody,
          ),
        ReminderMealSlot.lunch => (
            title: l10n.reminderLunchTitle,
            body: l10n.reminderLunchBody,
          ),
        ReminderMealSlot.dinner => (
            title: l10n.reminderDinnerTitle,
            body: l10n.reminderDinnerBody,
          ),
      };
}
