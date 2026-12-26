import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/profile/domain/account_actions.dart';

/// Overridden in `lib/app/feature_links.dart`, which can reach every
/// feature's data.
final accountActionsProvider = Provider<AccountActions>(
  (ref) => throw UnimplementedError('accountActionsProvider not overridden'),
);
