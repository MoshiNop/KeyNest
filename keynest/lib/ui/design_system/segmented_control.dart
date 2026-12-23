import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';

/// Choice between a few views or modes, with a pill that glides to the
/// selected one. Takes the width it is given and shrinks its labels to fit.
class KeyNestSegmentedControl<T> extends StatelessWidget {
  const KeyNestSegmentedControl({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<({T value, String label, IconData? icon})> options;
  final T selected;

  /// Null disables the control.
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final index = options.indexWhere((o) => o.value == selected);
    final last = options.length - 1;
    return Container(
      height: KeyNestTokens.minTouchTarget,
      padding: const EdgeInsets.all(4),
      decoration: ShapeDecoration(
        color: isDark
            ? KeyNestTokens.darkSurfaceVariant
            : KeyNestTokens.lightSurfaceVariant,
        shape: const StadiumBorder(),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (index >= 0)
            AnimatedAlign(
              duration: KeyNestMotion.duration(context, KeyNestMotion.spatial),
              curve: KeyNestMotion.spatial.curve,
              alignment: Alignment(last == 0 ? 0 : index / last * 2 - 1, 0),
              child: FractionallySizedBox(
                widthFactor: 1 / options.length,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    // The lighter of the two planes stands out from the track.
                    color: isDark
                        ? KeyNestTokens.selection(isDark)
                        : KeyNestTokens.segment(isDark),
                    shape: const StadiumBorder(),
                  ),
                ),
              ),
            ),
          Material(
            type: MaterialType.transparency,
            child: Row(
              children: [
                for (final option in options)
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: option.value == selected,
                      child: InkWell(
                        customBorder: const StadiumBorder(),
                        onTap: onChanged == null
                            ? null
                            : () => onChanged!(option.value),
                        child: _Label(
                          label: option.label,
                          icon: option.icon,
                          color: option.value == selected
                              ? KeyNestTokens.onSelection(isDark)
                              : KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.label, required this.icon, required this.color});

  final String label;
  final IconData? icon;
  final Color color;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<Color?>(
    tween: ColorTween(end: color),
    duration: KeyNestMotion.effects.duration,
    builder: (context, shown, _) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: shown),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: shown),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
