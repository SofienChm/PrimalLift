import 'package:flutter/foundation.dart';

/// Store pages of the production app, opened by the update popup. Dev and
/// staging builds open the same pages: they are never published.
abstract final class StoreLinks {
  /// App Store Connect app "PrimalLift" (Apple ID 6847166244).
  static final Uri appStore = Uri.parse(
    'https://apps.apple.com/app/id6847166244',
  );

  static final Uri playStore = Uri.parse(
    'https://play.google.com/store/apps/details?id=com.primallift.app',
  );

  /// The store of the current platform.
  static Uri get current =>
      defaultTargetPlatform == TargetPlatform.iOS ? appStore : playStore;
}
