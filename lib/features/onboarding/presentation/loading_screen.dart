import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// True once the launch animation has finished. The router keeps the loading
/// screen until then, so the animation is never cut short.
final splashDoneProvider = NotifierProvider<SplashDoneNotifier, bool>(
  SplashDoneNotifier.new,
);

/// Holds [splashDoneProvider].
class SplashDoneNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  /// Marks the launch animation as finished.
  void markDone() => state = true;
}

/// Shown at launch while the saved session is restored. It continues the
/// native splash (same logo with an empty circle, same background), then
/// draws the circle's arc from empty to full.
class LoadingScreen extends ConsumerStatefulWidget {
  const LoadingScreen({super.key});

  /// Length of the arc animation.
  static const Duration duration = Duration(milliseconds: 1100);

  /// Logical size of the logo; the native splash shows the same 1152 px
  /// image at 4x.
  static const double logoSize = 288;

  @override
  ConsumerState<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends ConsumerState<LoadingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: LoadingScreen.duration,
  );

  late final Animation<double> _sweep = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.isAnimating || _controller.isCompleted) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      // Reduced motion: show the full logo and move on at once.
      _controller.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) => _finish());
    } else {
      // The future completes outside the build phase, where providers may
      // change. It fails only if the screen is disposed first: nothing to do.
      unawaited(
        _controller.forward().orCancel.then((_) => _finish(), onError: (_) {}),
      );
    }
  }

  void _finish() {
    if (mounted) ref.read(splashDoneProvider.notifier).markDone();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox.square(
          dimension: LoadingScreen.logoSize,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/branding/splash_logo.png',
                excludeFromSemantics: true,
              ),
              AnimatedBuilder(
                animation: _sweep,
                builder: (context, child) => ClipPath(
                  clipper: ArcRevealClipper(_sweep.value),
                  child: child,
                ),
                child: Image.asset(
                  'assets/branding/splash_arc.png',
                  excludeFromSemantics: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Clips to a pie slice around the center that grows clockwise from just
/// before the arc's faded top end to just past the dot, as [progress] goes
/// from 0 to 1.
class ArcRevealClipper extends CustomClipper<Path> {
  ArcRevealClipper(this.progress);

  /// 0 = nothing shown, 1 = the whole arc and its dot.
  final double progress;

  // Angles of the arc in the logo art, clockwise from 3 o'clock.
  static const double _start = -100 * math.pi / 180;
  static const double _end = 170 * math.pi / 180;

  @override
  Path getClip(Size size) {
    final center = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: center, radius: size.longestSide);
    final sweep = (_end - _start) * progress.clamp(0, 1);
    return Path()
      ..moveTo(center.dx, center.dy)
      ..arcTo(rect, _start, sweep, false)
      ..close();
  }

  @override
  bool shouldReclip(ArcRevealClipper oldClipper) =>
      oldClipper.progress != progress;
}
