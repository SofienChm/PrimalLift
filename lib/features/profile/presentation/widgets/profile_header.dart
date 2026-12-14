import 'dart:io';

import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';

/// Avatar with an accent ring, name, subtitle and optional goal chip.
/// Tapping the avatar calls [onPhotoTap] to change the photo.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.name,
    required this.subtitle,
    required this.editLabel,
    required this.onEdit,
    required this.photoLabel,
    required this.onPhotoTap,
    this.photoPath,
    this.goalLabel,
    this.isGuest = false,
    super.key,
  });

  final String name;
  final String subtitle;
  final String editLabel;
  final VoidCallback onEdit;

  /// Accessibility label of the avatar button.
  final String photoLabel;
  final VoidCallback onPhotoTap;

  /// Profile photo on the device; the initials are shown when null.
  final String? photoPath;
  final String? goalLabel;
  final bool isGuest;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Semantics(
          container: true,
          button: true,
          label: photoLabel,
          child: GestureDetector(
            onTap: onPhotoTap,
            // The initials repeat the name shown below; keep the label short.
            child: ExcludeSemantics(
              child: Stack(
                children: [
                  Container(
                    width: 108,
                    height: 108,
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.accent, Color(0xFF8E1B14)],
                      ),
                    ),
                    child: _Avatar(name: name, photoPath: photoPath),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.scaffoldBackgroundColor,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.photo_camera_rounded,
                        size: 16,
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          name,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (goalLabel != null) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.flag_rounded,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  goalLabel!,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          width: 180,
          child: OutlinedButton.icon(
            onPressed: onEdit,
            icon: const Icon(Icons.edit_rounded, size: 18),
            label: Text(editLabel),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
            ),
          ),
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name, required this.photoPath});

  final String name;
  final String? photoPath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initials = CircleAvatar(
      backgroundColor: theme.colorScheme.surfaceContainerHighest,
      child: Text(
        _initials(name),
        style: theme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
        ),
      ),
    );
    final path = photoPath;
    if (path == null) return initials;
    return ClipOval(
      child: Image.file(
        File(path),
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        // A deleted or unreadable file falls back to the initials.
        errorBuilder: (_, _, _) => initials,
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    final first = parts.first.characters.first;
    final second = parts.length > 1 ? parts.last.characters.first : '';
    return (first + second).toUpperCase();
  }
}
