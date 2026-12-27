/// Workout reminders of this device: a local notification at one time on
/// the chosen weekdays. Per device (not synced): a reminder belongs to the
/// phone that rings. Off until the user turns it on.
class ReminderSettings {
  const ReminderSettings({
    this.enabled = false,
    this.weekdays = const {
      DateTime.monday,
      DateTime.wednesday,
      DateTime.friday,
    },
    this.minuteOfDay = 18 * 60,
  });

  /// Reads [json] written by [toJson]; invalid values fall back to the
  /// defaults rather than failing.
  factory ReminderSettings.fromJson(Map<String, Object?> json) {
    const defaults = ReminderSettings();
    final days = json['weekdays'];
    final minute = json['minuteOfDay'];
    return ReminderSettings(
      enabled: json['enabled'] == true,
      weekdays: days is List
          ? {
              for (final d in days)
                if (d is int && d >= DateTime.monday && d <= DateTime.sunday) d,
            }
          : defaults.weekdays,
      minuteOfDay: minute is int && minute >= 0 && minute < 24 * 60
          ? minute
          : defaults.minuteOfDay,
    );
  }

  final bool enabled;

  /// [DateTime] weekday numbers (1 = Monday … 7 = Sunday).
  final Set<int> weekdays;

  /// Local time of the reminder, in minutes after midnight.
  final int minuteOfDay;

  int get hour => minuteOfDay ~/ 60;
  int get minute => minuteOfDay % 60;

  /// Whether a notification will actually be scheduled.
  bool get isActive => enabled && weekdays.isNotEmpty;

  ReminderSettings copyWith({
    bool? enabled,
    Set<int>? weekdays,
    int? minuteOfDay,
  }) => ReminderSettings(
    enabled: enabled ?? this.enabled,
    weekdays: weekdays ?? this.weekdays,
    minuteOfDay: minuteOfDay ?? this.minuteOfDay,
  );

  /// Adds or removes [weekday].
  ReminderSettings toggleDay(int weekday) => copyWith(
    weekdays: weekdays.contains(weekday)
        ? ({...weekdays}..remove(weekday))
        : {...weekdays, weekday},
  );

  Map<String, Object?> toJson() => {
    'enabled': enabled,
    'weekdays': [...weekdays]..sort(),
    'minuteOfDay': minuteOfDay,
  };
}

/// How far ahead reminders are scheduled. The app tops them up every time
/// it opens, so they keep coming while it is used, and fall silent after a
/// month without opening it. Each one is a single notification at a local
/// time, so daylight saving changes never shift it, with no time zone data.
const reminderHorizonDays = 28;

/// The local times of the next reminders, strictly after [now], over
/// [reminderHorizonDays] days from today included. Empty when off.
List<DateTime> upcomingReminders(ReminderSettings settings, DateTime now) {
  if (!settings.isActive) return const [];
  return [
    for (var i = 0; i < reminderHorizonDays; i++)
      if (DateTime(
            now.year,
            now.month,
            now.day + i,
            settings.hour,
            settings.minute,
          )
          case final at
          when settings.weekdays.contains(at.weekday) && at.isAfter(now))
        at,
  ];
}
