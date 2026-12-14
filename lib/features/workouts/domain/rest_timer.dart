/// A countdown between two sets. Immutable.
///
/// Stored as an end instant rather than a ticking counter, so the remaining
/// time stays right after the app was paused or the device slept.
class RestTimer {
  const RestTimer._({required this.endsAt, required this.total});

  /// A timer of [duration] started at [now].
  factory RestTimer.start(DateTime now, Duration duration) =>
      RestTimer._(endsAt: now.add(duration), total: duration);

  /// Shortest and longest rest the user can choose in settings.
  static const Duration minDuration = Duration(seconds: 30);
  static const Duration maxDuration = Duration(minutes: 5);

  /// Step of the settings choice and of the in-timer −/+ buttons.
  static const Duration step = Duration(seconds: 15);

  final DateTime endsAt;

  /// Full length of the current countdown, used for the progress bar.
  final Duration total;

  Duration remaining(DateTime now) {
    final left = endsAt.difference(now);
    return left.isNegative ? Duration.zero : left;
  }

  bool isOver(DateTime now) => !now.isBefore(endsAt);

  /// Share of the rest still to go, from 1 (just started) to 0 (over).
  double progress(DateTime now) {
    if (total <= Duration.zero) return 0;
    final share = remaining(now).inMilliseconds / total.inMilliseconds;
    return share.clamp(0, 1).toDouble();
  }

  /// Adds [delta] (negative to shorten). Shortening never goes past [now];
  /// extending a timer that is already over restarts it from [now].
  RestTimer adjust(Duration delta, DateTime now) {
    if (isOver(now)) {
      return delta > Duration.zero ? RestTimer.start(now, delta) : this;
    }
    var end = endsAt.add(delta);
    if (end.isBefore(now)) end = now;
    final elapsed = total - endsAt.difference(now);
    return RestTimer._(endsAt: end, total: elapsed + end.difference(now));
  }
}
