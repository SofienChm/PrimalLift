import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

enum AppThemeMode { system, dark, light }

/// Device-level preferences. Usage analytics is on by default and can be
/// turned off in You > Privacy (owner's decision, 2026-12-29); crash reports
/// stay opt-in.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(WeightUnit.kg) WeightUnit weightUnit,
    @Default(AppThemeMode.dark) AppThemeMode themeMode,

    /// Null follows the system language.
    String? languageCode,
    @Default(true) bool analyticsConsent,
    @Default(false) bool crashReportsConsent,

    /// Default rest between sets, in seconds (chosen by the product owner).
    @Default(90) int restSeconds,

    /// Whether we already explained and asked for rest-over notifications,
    /// so the explanation is shown only once.
    @Default(false) bool restAlertsAsked,

    /// Whether a guest already saw the "create an account" card on a day
    /// summary; it is shown on the first summary only.
    @Default(false) bool summaryGuestPromptShown,

    /// Equipment the user has at home; empty means bodyweight only. Null
    /// until they choose, so Home workout asks on the first visit.
    List<Equipment>? homeEquipment,

    /// Training days per week the user aims for (1 to 7; product owner's
    /// default). Feeds the Home goal and the weekly streak.
    @Default(3) int weeklyGoal,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}
