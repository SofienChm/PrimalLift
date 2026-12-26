import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/auth/data/firebase_auth_repository.dart';
import 'package:primallift/features/auth/domain/auth_repository.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => FirebaseAuthRepository(
    fb.FirebaseAuth.instance,
    FirebaseFunctions.instance,
  ),
);

final authStateProvider = StreamProvider<AuthUser?>(
  (ref) => ref.watch(authRepositoryProvider).authStateChanges(),
);
