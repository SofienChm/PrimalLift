import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';

/// Tone of an [AppDialog]: sets the colour of its icon badge.
enum AppDialogTone {
  /// Brand accent: questions and information.
  accent,

  /// Something is lost if the user goes on (delete, discard, stop).
  destructive,
}

/// A button of an [AppDialog].
class AppDialogAction {
  const AppDialogAction({
    required this.label,
    required this.onPressed,
    this.busy = false,
  });

  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;

  /// Shows a spinner in place of the label.
  final bool busy;
}

/// Shows [builder]'s dialog with a fade and a slight zoom, over a dimmed
/// background. Use it for every popup so they all look alike.
Future<T?> showAppDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    transitionDuration: reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 220),
    pageBuilder: (context, _, _) => builder(context),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.92, end: 1).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// Asks the user to confirm. Returns true only when [confirmLabel] is tapped.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
  required String cancelLabel,
  IconData? icon,
  AppDialogTone tone = AppDialogTone.accent,
}) async {
  final result = await showAppDialog<bool>(
    context,
    builder: (context) => AppDialog(
      icon: icon,
      tone: tone,
      title: title,
      body: body,
      primary: AppDialogAction(
        label: confirmLabel,
        onPressed: () => Navigator.of(context).pop(true),
      ),
      secondary: AppDialogAction(
        label: cancelLabel,
        onPressed: () => Navigator.of(context).pop(false),
      ),
    ),
  );
  return result ?? false;
}

/// The app's popup: optional icon badge, centred title and text, optional
/// extra [content] (a field, notes), then full-width stacked buttons, the
/// main one on top.
class AppDialog extends StatelessWidget {
  const AppDialog({
    required this.title,
    required this.primary,
    this.secondary,
    this.body,
    this.content,
    this.icon,
    this.tone = AppDialogTone.accent,
    super.key,
  });

  final String title;
  final String? body;
  final Widget? content;
  final IconData? icon;
  final AppDialogTone tone;
  final AppDialogAction primary;
  final AppDialogAction? secondary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final iconColor = switch (tone) {
      AppDialogTone.accent => scheme.primary,
      AppDialogTone.destructive => scheme.error,
    };
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.xl,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xl + AppSpacing.xs,
            AppSpacing.xl,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (icon != null) ...[
                Center(
                  child: _IconBadge(icon: icon!, color: iconColor),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
              Semantics(
                header: true,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (body != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  body!,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
              if (content != null) ...[
                const SizedBox(height: AppSpacing.lg),
                content!,
              ],
              const SizedBox(height: AppSpacing.xl),
              FilledButton(
                onPressed: primary.busy ? null : primary.onPressed,
                child: _Label(action: primary),
              ),
              if (secondary != null) ...[
                const SizedBox(height: AppSpacing.xs),
                TextButton(
                  onPressed: secondary!.busy ? null : secondary!.onPressed,
                  style: TextButton.styleFrom(
                    foregroundColor: scheme.onSurfaceVariant,
                    minimumSize: const Size.fromHeight(
                      AppSpacing.minTouchTarget,
                    ),
                  ),
                  child: _Label(action: secondary!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.14),
      ),
      child: Icon(icon, color: color, size: 30),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.action});

  final AppDialogAction action;

  @override
  Widget build(BuildContext context) {
    if (!action.busy) return Text(action.label);
    return const SizedBox.square(
      dimension: 20,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }
}
