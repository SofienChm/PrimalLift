import 'package:flutter/material.dart';

/// Brand and surface colors. Never inline hex values in widgets.
abstract final class AppColors {
  static const Color accent = Color(0xFFFF3B30);

  // Dark theme
  static const Color darkBackground = Color(0xFF0B0B0D);
  static const Color darkSurface = Color(0xFF16161A);
  static const Color darkSurfaceElevated = Color(0xFF1F1F25);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFA1A1AA);

  // Light theme
  static const Color lightBackground = Color(0xFFF7F7F8);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFEFEFF2);
  static const Color lightTextPrimary = Color(0xFF0B0B0D);
  static const Color lightTextSecondary = Color(0xFF5C5C66);

  /// Exercise pictures are drawn on white; their tile keeps that background
  /// in both themes.
  static const Color mediaBackground = Color(0xFFFFFFFF);

  // Semantic
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFF9F0A);
}
