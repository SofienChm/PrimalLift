import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/constants/store_links.dart';
import 'package:primallift/core/widgets/app_dialog.dart';
import 'package:primallift/features/app_update/domain/app_update.dart';
import 'package:primallift/features/app_update/presentation/app_update_providers.dart';
import 'package:primallift/features/app_update/presentation/update_dialog.dart';

/// Announces a newer store release with [UpdateDialog]: on start and every
/// time the app comes back, once per version on this device. Optional: the
/// user can always choose "Later". Placed around the main shell, so the
/// popup never covers onboarding or sign-in.
class UpdateHost extends ConsumerStatefulWidget {
  const UpdateHost({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<UpdateHost> createState() => _UpdateHostState();
}

class _UpdateHostState extends ConsumerState<UpdateHost> {
  late final AppLifecycleListener _lifecycle;

  /// One check at a time, so two resumes never open two popups.
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _check() {
    if (_checking || !mounted) return;
    _checking = true;
    unawaited(_run().whenComplete(() => _checking = false));
  }

  Future<AvailableUpdate?> _find(AppUpdateRepository repository) async {
    try {
      return updateToShow(
        installed: await repository.installedVersion(),
        latest: await repository.latestRelease(),
        shown: repository.shownVersion(),
      );
    } on Object catch (error) {
      // The popup is a convenience: never break the app for it.
      if (kDebugMode) debugPrint('Update check failed: $error');
      return null;
    }
  }

  Future<void> _run() async {
    final repository = ref.read(appUpdateRepositoryProvider);
    final update = await _find(repository);
    if (update == null || !mounted) return;
    // Recorded before showing: "once per version" holds even if the app is
    // closed while the popup is open.
    await repository.markShown(update.version);
    if (!mounted) return;
    final analytics = ref.read(analyticsProvider);
    unawaited(analytics.log(AnalyticsEvent.updatePopupShown(update.version)));
    final wantsUpdate = await showAppDialog<bool>(
      context,
      builder: (_) => UpdateDialog(update: update),
    );
    if (wantsUpdate ?? false) {
      unawaited(
        analytics.log(AnalyticsEvent.updatePopupUpdate(update.version)),
      );
      await ref.read(storeOpenerProvider)(StoreLinks.current);
    } else {
      // "Later", or closed by tapping outside.
      unawaited(analytics.log(AnalyticsEvent.updatePopupLater(update.version)));
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
