import 'dart:math';

/// Characters of a share code: digits and capitals without the look-alikes
/// 0/O and 1/I, so a code read aloud or copied by hand stays right.
const shareCodeAlphabet = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';

/// Length of a share code: 32^6 (about a billion) codes.
const shareCodeLength = 6;

/// A random share code. Pass a secure [random]: codes are the only key to a
/// shared program.
String generateShareCode(Random random) => String.fromCharCodes([
  for (var i = 0; i < shareCodeLength; i++)
    shareCodeAlphabet.codeUnitAt(random.nextInt(shareCodeAlphabet.length)),
]);

/// [input] as a valid code (upper case, spaces and dashes removed), or null
/// when it cannot be one.
String? normalizeShareCode(String input) {
  final code = input.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');
  if (code.length != shareCodeLength) return null;
  for (final unit in code.codeUnits) {
    if (!shareCodeAlphabet.codeUnits.contains(unit)) return null;
  }
  return code;
}

/// Path segment of a program link: `https://<host>/p/<code>`.
const programLinkSegment = 'p';

/// The link that opens the shared program [code]: the app when it is
/// installed (App Links, Universal Links), otherwise a web page with the
/// code and the store buttons.
Uri programLink(String host, String code) =>
    Uri(scheme: 'https', host: host, pathSegments: [programLinkSegment, code]);

/// The share code of a program link path (`/p/<code>`, any host), or null
/// when [uri] is not one.
String? shareCodeFromLink(Uri uri) {
  final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  if (segments.length != 2 || segments.first != programLinkSegment) {
    return null;
  }
  return normalizeShareCode(segments.last);
}
