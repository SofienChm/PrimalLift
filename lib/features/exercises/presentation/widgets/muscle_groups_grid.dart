import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Muscle groups, three per row: the body with the muscle highlighted and
/// its name. Tapping one opens its exercises.
class SliverMuscleGroupsGrid extends StatelessWidget {
  const SliverMuscleGroupsGrid({
    required this.groups,
    required this.onTap,
    super.key,
  });

  final List<MuscleGroup> groups;
  final ValueChanged<MuscleGroup> onTap;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 0.8,
      ),
      itemCount: groups.length,
      itemBuilder: (context, index) =>
          _MuscleGroupTile(group: groups[index], onTap: onTap),
    );
  }
}

class _MuscleGroupTile extends StatelessWidget {
  const _MuscleGroupTile({required this.group, required this.onTap});

  final MuscleGroup group;
  final ValueChanged<MuscleGroup> onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = group.label(AppLocalizations.of(context));
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onTap(group),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              children: [
                Expanded(
                  child: SvgPicture.asset(group.iconAsset),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
