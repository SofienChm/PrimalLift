import 'package:primallift/features/profile/domain/user_profile.dart';

abstract interface class ProfileRepository {
  UserProfile load(String uid);
  Future<void> save(String uid, UserProfile profile);
}
