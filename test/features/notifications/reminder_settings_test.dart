import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/notifications/domain/reminder_settings.dart';

void main() {
  group('ReminderSettings', () {
    test('defaults: off, Mon/Wed/Fri at 18:00', () {
      const s = ReminderSettings();
      expect(s.enabled, isFalse);
      expect(s.weekdays, {1, 3, 5});
      expect((s.hour, s.minute), (18, 0));
      expect(s.isActive, isFalse);
    });

    test('round-trips through JSON', () {
      const s = ReminderSettings(
        enabled: true,
        weekdays: {7, 2},
        minuteOfDay: 7 * 60 + 30,
      );
      final back = ReminderSettings.fromJson(s.toJson());
      expect(s.toJson()['weekdays'], [2, 7]);
      expect(back.enabled, isTrue);
      expect(back.weekdays, {2, 7});
      expect(back.minuteOfDay, 450);
    });

    test('bad JSON values fall back to defaults', () {
      final s = ReminderSettings.fromJson({
        'enabled': 'yes',
        'weekdays': [0, 3, 8, 'x'],
        'minuteOfDay': 9999,
      });
      expect(s.enabled, isFalse);
      expect(s.weekdays, {3});
      expect(s.minuteOfDay, 18 * 60);
      expect(ReminderSettings.fromJson(const {}).weekdays, {1, 3, 5});
    });

    test('toggles days; no day means nothing scheduled', () {
      const s = ReminderSettings(enabled: true, weekdays: {1});
      expect(s.toggleDay(2).weekdays, {1, 2});
      final none = s.toggleDay(1);
      expect(none.weekdays, isEmpty);
      expect(none.isActive, isFalse);
    });
  });

  group('upcomingReminders', () {
    // Wednesday 30 December 2026, 17:00.
    final now = DateTime(2026, 12, 30, 17);
    const on = ReminderSettings(enabled: true);

    test('nothing when off', () {
      expect(upcomingReminders(const ReminderSettings(), now), isEmpty);
    });

    test('the chosen weekdays at the chosen time, over 4 weeks', () {
      final times = upcomingReminders(on, now);

      expect(times.first, DateTime(2026, 12, 30, 18), reason: 'later today');
      expect(times[1], DateTime(2027, 1, 1, 18));
      expect(times[2], DateTime(2027, 1, 4, 18));
      expect(times.every((t) => {1, 3, 5}.contains(t.weekday)), isTrue);
      expect(times.every((t) => t.hour == 18 && t.minute == 0), isTrue);
      expect(times, hasLength(12), reason: '3 a week for 4 weeks');
      expect(times.last, DateTime(2027, 1, 25, 18), reason: '28 days');
    });

    test('a time already passed today starts next time', () {
      final times = upcomingReminders(on, DateTime(2026, 12, 30, 18));
      expect(times.first, DateTime(2027, 1, 1, 18));
    });

    test('at most one per day', () {
      const daily = ReminderSettings(
        enabled: true,
        weekdays: {1, 2, 3, 4, 5, 6, 7},
        minuteOfDay: 6 * 60,
      );
      final times = upcomingReminders(daily, now);
      expect(
        times,
        hasLength(reminderHorizonDays - 1),
        reason: "today's 6:00 has passed",
      );
      expect(
        times.map((t) => DateTime(t.year, t.month, t.day)).toSet(),
        hasLength(times.length),
      );
    });
  });
}
