import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/platform.dart';

/// Clean styled chip component for KeyNest filters and selectors.
class KeyNestChip extends StatelessWidget {
  const KeyNestChip({
    super.key,
    required this.label,
    this.icon,
    this.isSelected = false,
    this.showCheckmark = true,
    this.onTap,
    this.trailingIcon,
  });

  final String label;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool isSelected;

  /// Whether a check takes the place of [icon] while selected.
  final bool showCheckmark;
  final VoidCallback? onTap;

  /// Height of the visible part; on touch screens the target around it is
  /// [KeyNestTokens.minTouchTarget] high.
  static double get height => KeyNestPlatform.isDesktopOrWeb ? 32 : 38;

  /// Resting chips are rounded squares, selected ones pills.
  static double radius({required bool isSelected}) => isSelected ? 20 : 12;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;

    final color = isSelected
        ? KeyNestTokens.onSelection(isDark)
        : KeyNestTokens.textPrimaryFor(isDark);
    final iconColor = isSelected
        ? color
        : KeyNestTokens.textSecondaryFor(isDark);
    final leading = isSelected && showCheckmark ? KeyNestSymbols.check : icon;

    return KeyNestPressScale(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: isDesktop ? height : KeyNestTokens.minTouchTarget,
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: AnimatedContainer(
            duration: KeyNestMotion.duration(
              context,
              KeyNestMotion.spatialFast,
            ),
            curve: Curves.easeOutCubic,
            constraints: BoxConstraints(minHeight: height),
            padding: EdgeInsets.only(
              left: leading == null ? 14 : 10,
              right: trailingIcon == null ? 14 : 10,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? KeyNestTokens.selection(isDark)
                  : KeyNestTokens.segment(isDark),
              borderRadius: BorderRadius.circular(
                radius(isSelected: isSelected),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leading != null) ...[
                  Icon(leading, size: 18, color: iconColor),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: (isDesktop
                          ? theme.textTheme.labelMedium
                          : theme.textTheme.labelLarge)
                      ?.copyWith(color: color),
                ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: 4),
                  Icon(trailingIcon, size: 18, color: iconColor),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
