import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/presentation/equipment_ui.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Lets the user tick the equipment they own, or "No equipment". The two are
/// exclusive: ticking one clears the other.
class EquipmentPicker extends StatefulWidget {
  const EquipmentPicker({
    required this.initial,
    required this.onSave,
    super.key,
  });

  /// Saved choice; null when the user never chose, so nothing is ticked.
  final Set<Equipment>? initial;

  /// Receives the owned equipment; empty means bodyweight only.
  final ValueChanged<Set<Equipment>> onSave;

  @override
  State<EquipmentPicker> createState() => _EquipmentPickerState();
}

class _EquipmentPickerState extends State<EquipmentPicker> {
  late final Set<Equipment> _owned = {...?widget.initial};
  late bool _none = widget.initial?.isEmpty ?? false;

  void _toggleNone() => setState(() {
    _none = !_none;
    if (_none) _owned.clear();
  });

  void _toggle(Equipment item) => setState(() {
    if (!_owned.remove(item)) _owned.add(item);
    if (_owned.isNotEmpty) _none = false;
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final canSave = _none || _owned.isNotEmpty;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.equipmentPickerTitle,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.equipmentPickerBody,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _Option(
                  label: l10n.equipmentNone,
                  selected: _none,
                  onTap: _toggleNone,
                ),
                for (final item in Equipment.homeOptions)
                  _Option(
                    label: item.label(l10n),
                    selected: _owned.contains(item),
                    onTap: () => _toggle(item),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: FilledButton(
              onPressed: canSave ? () => widget.onSave({..._owned}) : null,
              child: Text(l10n.equipmentSave),
            ),
          ),
        ],
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          side: BorderSide(
            color: selected ? scheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: CheckboxListTile(
          value: selected,
          onChanged: (_) => onTap(),
          title: Text(label),
        ),
      ),
    );
  }
}
