import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';

/// Picture of an exercise: its bundled photo (`<id>.webp`), else the older
/// bundled [image], else its muscle icon.
class ExerciseMedia extends ConsumerWidget {
  const ExerciseMedia({
    required this.exerciseId,
    required this.iconAsset,
    this.image,
    super.key,
  });

  final String exerciseId;
  final String? image;
  final String iconAsset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = this.image;
    final icon = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: SvgPicture.asset(iconAsset),
      ),
    );
    final fallback = image == null
        ? icon
        : Image.asset(
            image,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => icon,
          );
    // Photos are added over time: a missing one is expected, not an error.
    final photo = ref.watch(exercisePhotosProvider).value?[exerciseId];

    return ExcludeSemantics(
      child: ColoredBox(
        color: AppColors.mediaBackground,
        child: photo == null
            ? fallback
            : Image.asset(
                photo,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => fallback,
              ),
      ),
    );
  }
}
