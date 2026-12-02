import 'package:timezone/timezone.dart' as tz;

enum ReminderMealSlot {
  breakfast(
    id: 1001,
    hour: 8,
    minute: 0,
    prefKey: 'yakurtlife_reminder_breakfast',
  ),
  lunch(
    id: 1002,
    hour: 12,
    minute: 30,
    prefKey: 'yakurtlife_reminder_lunch',
  ),
  dinner(
    id: 1003,
    hour: 19,
    minute: 0,
    prefKey: 'yakurtlife_reminder_dinner',
  );

  const ReminderMealSlot({
    required this.id,
    required this.hour,
    required this.minute,
    required this.prefKey,
  });

  final int id;
  final int hour;
  final int minute;
  final String prefKey;

  String get formattedTime =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}

class ReminderSettings {
  const ReminderSettings({
    required this.enabled,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  static const masterPrefKey = 'yakurtlife_reminders';

  final bool enabled;
  final bool breakfast;
  final bool lunch;
  final bool dinner;

  bool isSlotEnabled(ReminderMealSlot slot) => switch (slot) {
        ReminderMealSlot.breakfast => breakfast,
        ReminderMealSlot.lunch => lunch,
        ReminderMealSlot.dinner => dinner,
      };
}

class ScheduledReminderItem {
  const ScheduledReminderItem({
    required this.slot,
    required this.scheduledAt,
  });

  final ReminderMealSlot slot;
  final tz.TZDateTime scheduledAt;

  int get id => slot.id;
}

class ReminderSchedulePlan {
  const ReminderSchedulePlan({
    required this.toSchedule,
    required this.toCancelIds,
  });

  final List<ScheduledReminderItem> toSchedule;
  final List<int> toCancelIds;
}

class ReminderScheduleCalculator {
  ReminderScheduleCalculator._();

  /// Computes the next strictly future occurrence for [hour]:[minute] in
  /// [location]. Uses calendar-day addition so DST shifts keep the intended
  /// wall-clock hour/minute.
  static tz.TZDateTime nextOccurrence({
    required int hour,
    required int minute,
    required tz.TZDateTime now,
    required tz.Location location,
  }) {
    final localNow = tz.TZDateTime.from(now, location);
    var candidate = tz.TZDateTime(
      location,
      localNow.year,
      localNow.month,
      localNow.day,
      hour,
      minute,
    );
    if (!candidate.isAfter(localNow)) {
      candidate = tz.TZDateTime(
        location,
        localNow.year,
        localNow.month,
        localNow.day + 1,
        hour,
        minute,
      );
    }
    return candidate;
  }

  static ReminderSchedulePlan buildPlan({
    required ReminderSettings settings,
    required tz.TZDateTime now,
    required tz.Location location,
  }) {
    if (!settings.enabled) {
      return ReminderSchedulePlan(
        toSchedule: const [],
        toCancelIds: [for (final slot in ReminderMealSlot.values) slot.id],
      );
    }
    final toSchedule = <ScheduledReminderItem>[];
    final toCancel = <int>[];
    for (final slot in ReminderMealSlot.values) {
      if (settings.isSlotEnabled(slot)) {
        toSchedule.add(
          ScheduledReminderItem(
            slot: slot,
            scheduledAt: nextOccurrence(
              hour: slot.hour,
              minute: slot.minute,
              now: now,
              location: location,
            ),
          ),
        );
      } else {
        toCancel.add(slot.id);
      }
    }
    return ReminderSchedulePlan(toSchedule: toSchedule, toCancelIds: toCancel);
  }

  /// Resolves an IANA [tz.Location] matching [localNow]'s current offset so
  /// scheduled notifications adapt automatically when the device timezone
  /// changes without requiring an extra native plugin.
  static tz.Location resolveLocalLocation(DateTime localNow) {
    final targetOffset = localNow.timeZoneOffset;
    final tzName = localNow.timeZoneName;

    // 1. Direct lookup if platform already exposes an IANA name.
    try {
      return tz.getLocation(tzName);
    } catch (_) {}

    // 2. Match exact offset + abbreviation in the initialized TZ database.
    tz.Location? offsetMatch;
    for (final loc in tz.timeZoneDatabase.locations.values) {
      final zone = loc.timeZone(localNow.millisecondsSinceEpoch);
      if (zone.offset == targetOffset) {
        if (zone.abbreviation == tzName) {
          return loc;
        }
        offsetMatch ??= loc;
      }
    }
    if (offsetMatch != null) {
      return offsetMatch;
    }

    // 3. Fallback to Etc/GMT±H for whole-hour offsets, else UTC.
    if (localNow.timeZoneOffset.inMinutes % 60 == 0) {
      final hours = localNow.timeZoneOffset.inHours;
      final sign = hours >= 0 ? '-' : '+';
      try {
        return tz.getLocation('Etc/GMT$sign${hours.abs()}');
      } catch (_) {}
    }
    return tz.UTC;
  }
}
