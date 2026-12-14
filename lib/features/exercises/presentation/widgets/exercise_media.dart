import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';

/// Picture of an exercise, or its muscle icon when it has no picture.
class ExerciseMedia extends StatelessWidget {
  const ExerciseMedia({required this.iconAsset, this.image, super.key});

  final String? image;
  final String iconAsset;

  @override
  Widget build(BuildContext context) {
    final image = this.image;
    final icon = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: SvgPicture.asset(iconAsset),
      ),
    );
    if (image == null) return ExcludeSemantics(child: icon);
    return ExcludeSemantics(
      child: ColoredBox(
        color: AppColors.mediaBackground,
        child: Image.asset(
          image,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => icon,
        ),
      ),
    );
  }
}
