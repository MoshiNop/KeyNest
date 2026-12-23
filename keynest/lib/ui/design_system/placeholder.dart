import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/ui/design_system/shapes.dart';

/// Centered icon, title and one line of help for screens with nothing to show.
class KeyNestPlaceholder extends StatelessWidget {
  const KeyNestPlaceholder({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    this.hue = KeyNestHue.indigo,
    this.shape = KeyNestShape.squircle,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  final KeyNestHue hue;
  final KeyNestShape shape;

  /// Tonal look for the button of an empty view, which leaves the filled one to
  /// the main action of the screen.
  static ButtonStyle actionStyle(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return FilledButton.styleFrom(
      backgroundColor: colors.primaryContainer,
      foregroundColor: colors.onPrimaryContainer,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              KeyNestEntrance(
                child: KeyNestShapeIcon(
                  icon: icon,
                  hue: hue,
                  shape: shape,
                  size: 88,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
              ),
              if (action != null) ...[const SizedBox(height: 24), action!],
            ],
          ),
        ),
      ),
    );
  }
}
