/// "m:ss", e.g. 90 s → "1:30". Rounds up so a countdown shows "0:01" until
/// it is really over, never "0:00" early.
String formatMinSec(Duration duration) {
  final ms = duration.isNegative ? 0 : duration.inMilliseconds;
  final seconds = (ms / 1000).ceil();
  final minutes = seconds ~/ 60;
  return '$minutes:${(seconds % 60).toString().padLeft(2, '0')}';
}
