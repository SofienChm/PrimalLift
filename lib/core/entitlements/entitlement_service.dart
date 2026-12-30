import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Features that a future premium tier may restrict. Only gated features are
/// listed; everything else is always available.
enum GatedFeature {
  /// Sharing a custom program with a code.
  shareProgram,
}

/// Decides which [GatedFeature]s the user may use. Screens ask this instead
/// of holding any paywall logic, so a premium tier can be added in one place.
// ignore: one_member_abstracts, an interface so a premium tier can replace it.
abstract interface class EntitlementService {
  bool canUse(GatedFeature feature);
}

/// The app is free for now: every feature is available.
class FreeEntitlementService implements EntitlementService {
  const FreeEntitlementService();

  @override
  bool canUse(GatedFeature feature) => true;
}

final entitlementServiceProvider = Provider<EntitlementService>(
  (_) => const FreeEntitlementService(),
);
