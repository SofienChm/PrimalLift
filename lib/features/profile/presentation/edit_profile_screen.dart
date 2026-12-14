import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/profile/presentation/profile_labels.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _height;
  late final TextEditingController _weight;
  late final WeightUnit _unit;

  Gender? _gender;
  DateTime? _birthDate;
  FitnessGoal? _goal;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileProvider);
    _unit = ref.read(settingsProvider).weightUnit;
    _name = TextEditingController(text: profile.displayName ?? '');
    _height = TextEditingController(
      text: profile.heightCm == null ? '' : formatNumber(profile.heightCm!),
    );
    _weight = TextEditingController(
      text: profile.weightKg == null
          ? ''
          : formatNumber(_unit.fromKg(profile.weightKg!)),
    );
    _gender = profile.gender;
    _birthDate = profile.birthDate;
    _goal = profile.goal;
  }

  @override
  void dispose() {
    _name.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  double? _parse(String text) {
    final cleaned = text.trim().replaceAll(',', '.');
    return cleaned.isEmpty ? null : double.tryParse(cleaned);
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 25),
      firstDate: DateTime(now.year - 100),
      lastDate: now,
    );
    if (picked != null) setState(() => _birthDate = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    final weight = _parse(_weight.text);
    final name = _name.text.trim();

    await ref
        .read(profileProvider.notifier)
        .save(
          UserProfile(
            displayName: name.isEmpty ? null : name,
            gender: _gender,
            birthDate: _birthDate,
            heightCm: _parse(_height.text),
            weightKg: weight == null ? null : _unit.toKg(weight),
            goal: _goal,
          ),
        );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.profileSaved)));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.editProfile,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                maxLength: 40,
                decoration: InputDecoration(
                  labelText: l10n.fieldName,
                  counterText: '',
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _SectionLabel(l10n.fieldGender),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final gender in Gender.values)
                    ChoiceChip(
                      label: Text(gender.label(l10n)),
                      selected: _gender == gender,
                      onSelected: (selected) =>
                          setState(() => _gender = selected ? gender : null),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              _SectionLabel(l10n.fieldBirthDate),
              InkWell(
                onTap: _pickBirthDate,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    suffixIcon: Icon(Icons.calendar_today_rounded, size: 20),
                  ),
                  child: Text(
                    _birthDate == null
                        ? '—'
                        : DateFormat.yMMMMd(locale).format(_birthDate!),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _height,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.fieldHeight,
                        suffixText: 'cm',
                      ),
                      validator: (v) {
                        final value = _parse(v ?? '');
                        if (v == null || v.trim().isEmpty) return null;
                        return (value == null || value < 50 || value > 260)
                            ? l10n.errorHeight
                            : null;
                      },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: TextFormField(
                      controller: _weight,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.fieldWeight,
                        suffixText: _unit.symbol,
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        final value = _parse(v);
                        if (value == null) return l10n.errorWeight;
                        final kg = _unit.toKg(value);
                        return (kg < 20 || kg > 400) ? l10n.errorWeight : null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              _SectionLabel(l10n.fieldGoal),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final goal in FitnessGoal.values)
                    ChoiceChip(
                      label: Text(goal.label(l10n)),
                      selected: _goal == goal,
                      onSelected: (selected) =>
                          setState(() => _goal = selected ? goal : null),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              FilledButton(onPressed: _save, child: Text(l10n.save)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text(
        text,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
