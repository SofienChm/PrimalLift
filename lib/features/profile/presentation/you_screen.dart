import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/time/duration_format.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/core/widgets/guest_card.dart';
import 'package:primallift/core/widgets/option_sheet.dart';
import 'package:primallift/features/auth/presentation/auth_controller.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/profile/presentation/profile_labels.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/profile/presentation/widgets/photo_action_sheet.dart';
import 'package:primallift/features/profile/presentation/widgets/profile_header.dart';
import 'package:primallift/features/profile/presentation/widgets/rest_time_sheet.dart';
import 'package:primallift/features/profile/presentation/widgets/settings_card.dart';
import 'package:primallift/features/profile/presentation/widgets/stat_tile.dart';
import 'package:primallift/features/settings/domain/app_language.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/presentation/app_language_label.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/rest_timer.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// "You" tab: profile, body stats, preferences, privacy and account.
class YouScreen extends ConsumerWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authStateProvider).value;
    final profile = ref.watch(profileProvider);
    final settings = ref.watch(settingsProvider);
    final isGuest = user?.isAnonymous ?? true;

    final name = _displayName(l10n, profile, user?.email, isGuest: isGuest);
    final age = profile.ageAt(DateTime.now());
    final weightKg = profile.weightKg;
    void edit() => context.push('/profile/edit');

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xxl,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          children: [
            ProfileHeader(
              name: name,
              subtitle: isGuest ? l10n.guestSession : (user?.email ?? ''),
              goalLabel: profile.goal?.label(l10n),
              editLabel: l10n.editProfile,
              onEdit: edit,
              photoPath: ref.watch(profilePhotoPathProvider).value,
              photoLabel: l10n.profilePhotoChange,
              onPhotoTap: () => _changePhoto(context, ref, l10n, profile),
            ),
            const SizedBox(height: AppSpacing.xl),
            if (isGuest) ...[
              GuestCard(
                title: l10n.guestCardTitle,
                body: l10n.guestBanner,
                actionLabel: l10n.createAccount,
                onAction: () => context.push('/sign-up'),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    icon: Icons.monitor_weight_rounded,
                    label: l10n.fieldWeight,
                    value: weightKg == null
                        ? null
                        : formatNumber(settings.weightUnit.fromKg(weightKg)),
                    unit: settings.weightUnit.symbol,
                    onTap: edit,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: StatTile(
                    icon: Icons.height_rounded,
                    label: l10n.fieldHeight,
                    value: profile.heightCm == null
                        ? null
                        : formatNumber(profile.heightCm!),
                    unit: 'cm',
                    onTap: edit,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: StatTile(
                    icon: Icons.cake_rounded,
                    label: l10n.fieldAge,
                    value: age?.toString(),
                    onTap: edit,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            SettingsCard(
              title: l10n.sectionPreferences,
              children: [
                SettingsTile(
                  icon: Icons.scale_rounded,
                  title: l10n.unitsTitle,
                  trailing: SegmentedButton<WeightUnit>(
                    showSelectedIcon: false,
                    style: SegmentedButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                    segments: [
                      for (final unit in WeightUnit.values)
                        ButtonSegment(value: unit, label: Text(unit.symbol)),
                    ],
                    selected: {settings.weightUnit},
                    onSelectionChanged: (s) => ref
                        .read(settingsProvider.notifier)
                        .setWeightUnit(s.first),
                  ),
                ),
                SettingsTile(
                  icon: Icons.timer_outlined,
                  title: l10n.restTitle,
                  subtitle:
                      '${l10n.restSettingSubtitle} · '
                      '${formatMinSec(Duration(seconds: settings.restSeconds))}',
                  onTap: () => _pickRestTime(context, ref, settings),
                ),
                SettingsTile(
                  icon: Icons.language_rounded,
                  title: l10n.languageTitle,
                  subtitle: _languageLabel(l10n, settings.languageCode),
                  onTap: () => _pickLanguage(context, ref, l10n, settings),
                ),
                SettingsTile(
                  icon: Icons.dark_mode_rounded,
                  title: l10n.appearanceTitle,
                  subtitle: _themeLabel(l10n, settings.themeMode),
                  onTap: () => _pickTheme(context, ref, l10n, settings),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            SettingsCard(
              title: l10n.sectionPrivacy,
              children: [
                SettingsTile(
                  icon: Icons.insights_rounded,
                  title: l10n.analyticsTitle,
                  subtitle: l10n.analyticsSubtitle,
                  trailing: Switch(
                    value: settings.analyticsConsent,
                    onChanged: (v) => ref
                        .read(settingsProvider.notifier)
                        .setAnalyticsConsent(enabled: v),
                  ),
                ),
                SettingsTile(
                  icon: Icons.bug_report_rounded,
                  title: l10n.crashTitle,
                  subtitle: l10n.crashSubtitle,
                  trailing: Switch(
                    value: settings.crashReportsConsent,
                    onChanged: (v) => ref
                        .read(settingsProvider.notifier)
                        .setCrashReportsConsent(enabled: v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            SettingsCard(
              title: l10n.sectionAccount,
              children: [
                SettingsTile(
                  icon: Icons.logout_rounded,
                  title: l10n.signOut,
                  destructive: true,
                  onTap: () =>
                      ref.read(authControllerProvider.notifier).signOut(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _displayName(
    AppLocalizations l10n,
    UserProfile profile,
    String? email, {
    required bool isGuest,
  }) {
    final name = profile.displayName?.trim();
    if (name != null && name.isNotEmpty) return name;
    if (isGuest) return l10n.guestLabel;
    return email?.split('@').first ?? l10n.athleteFallback;
  }

  static String _languageLabel(AppLocalizations l10n, String? code) =>
      (AppLanguage.fromCode(code) ?? AppLanguage.english).nativeName(l10n);

  static String _themeLabel(AppLocalizations l10n, AppThemeMode mode) =>
      switch (mode) {
        AppThemeMode.system => l10n.themeSystem,
        AppThemeMode.dark => l10n.themeDark,
        AppThemeMode.light => l10n.themeLight,
      };

  static Future<void> _pickLanguage(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    AppSettings settings,
  ) async {
    final picked = await showOptionSheet<AppLanguage>(
      context,
      title: l10n.languageTitle,
      selected:
          AppLanguage.fromCode(settings.languageCode) ?? AppLanguage.english,
      options: [
        for (final language in AppLanguage.values)
          SheetOption(language, language.nativeName(l10n)),
      ],
    );
    if (picked != null) {
      await ref.read(settingsProvider.notifier).setLanguage(picked.value);
    }
  }

  static Future<void> _pickRestTime(
    BuildContext context,
    WidgetRef ref,
    AppSettings settings,
  ) async {
    final seconds = await showRestTimeSheet(
      context,
      seconds: settings.restSeconds,
      min: RestTimer.minDuration,
      max: RestTimer.maxDuration,
      step: RestTimer.step,
    );
    if (seconds != null) {
      await ref.read(settingsProvider.notifier).setRestSeconds(seconds);
    }
  }

  static Future<void> _pickTheme(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    AppSettings settings,
  ) async {
    final picked = await showOptionSheet<AppThemeMode>(
      context,
      title: l10n.appearanceTitle,
      selected: settings.themeMode,
      options: [
        for (final mode in AppThemeMode.values)
          SheetOption(mode, _themeLabel(l10n, mode)),
      ],
    );
    if (picked != null) {
      await ref.read(settingsProvider.notifier).setThemeMode(picked.value);
    }
  }

  Future<void> _changePhoto(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    UserProfile profile,
  ) async {
    final action = await showPhotoActionSheet(
      context,
      hasPhoto: profile.photoFile != null,
    );
    final notifier = ref.read(profileProvider.notifier);
    switch (action) {
      case null:
        return;
      case RemovePhoto():
        await notifier.removePhoto();
      case PickPhoto(:final source):
        final ok = await notifier.pickPhoto(source);
        if (!ok && context.mounted) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(l10n.profilePhotoError)));
        }
    }
  }
}
