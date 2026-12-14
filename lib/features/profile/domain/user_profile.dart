import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

enum Gender { male, female, other, preferNotToSay }

enum FitnessGoal { buildMuscle, loseFat, getStronger, stayActive }

/// Personal details. Weight and height are stored in kg and cm.
@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    String? displayName,
    Gender? gender,
    DateTime? birthDate,
    double? heightCm,
    double? weightKg,
    FitnessGoal? goal,

    /// File name of the profile photo kept on the device; null shows the
    /// initials.
    String? photoFile,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}

extension UserProfileX on UserProfile {
  /// Age in whole years, or null when the birth date is unknown.
  int? ageAt(DateTime now) {
    final birth = birthDate;
    if (birth == null) return null;
    var age = now.year - birth.year;
    final hadBirthday =
        now.month > birth.month ||
        (now.month == birth.month && now.day >= birth.day);
    if (!hadBirthday) age--;
    return age < 0 ? null : age;
  }
}
