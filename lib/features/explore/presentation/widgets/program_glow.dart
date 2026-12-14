import 'package:flutter/material.dart';

/// Soft accent glow from the top-right corner, behind program headers.
class ProgramGlow extends StatelessWidget {
  const ProgramGlow({super.key, this.strength = 0.28});

  /// Opacity of the accent at the center of the glow.
  final double strength;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.3,
          colors: [
            primary.withValues(alpha: strength),
            primary.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}
