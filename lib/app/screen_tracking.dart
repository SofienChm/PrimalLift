import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:primallift/core/analytics/analytics.dart';

/// Sends a screen view each time [router] shows another screen or tab, named
/// by its route without ids (`/exercise-log`). Returns a function that stops
/// tracking.
void Function() trackScreens(GoRouter router, Analytics analytics) {
  String? last;
  void report() {
    final template = router.routerDelegate.currentConfiguration.fullPath;
    if (template.isEmpty) return;
    final screen = screenNameFor(template);
    // Rebuilds and query changes (another day in the logger) are not a new
    // screen.
    if (screen == last) return;
    last = screen;
    unawaited(analytics.logScreen(screen));
  }

  router.routerDelegate.addListener(report);
  return () => router.routerDelegate.removeListener(report);
}
