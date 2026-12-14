import 'package:flutter/material.dart';

/// Shown for a moment at launch while the saved session is restored. It
/// continues the native splash (same logo, same background).
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/branding/splash_logo.png',
          width: 192,
          excludeFromSemantics: true,
        ),
      ),
    );
  }
}
