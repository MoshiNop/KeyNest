import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';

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
  final dynamic icon;
  final dynamic trailingIcon;
  final bool isSelected;
  final bool showCheckmark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bg = isSelected
        ? KeyNestTokens.selection(isDark)
        : Colors.transparent;
    final textColor = isSelected
        ? KeyNestTokens.primaryColorFor(isDark)
        : KeyNestTokens.textPrimaryFor(isDark);
    final border = Border.all(
      color: isSelected ? Colors.transparent : KeyNestTokens.hairline(isDark),
    );

    Widget? iconWidget;
    if (icon != null) {
      if (icon is IconData) {
        iconWidget = Icon(icon as IconData, size: 15, color: textColor);
      } else if (icon is Widget) {
        iconWidget = icon as Widget;
      }
    }

    Widget? trailingWidget;
    if (trailingIcon != null) {
      if (trailingIcon is IconData) {
        trailingWidget = Icon(
          trailingIcon as IconData,
          size: 15,
          color: textColor,
        );
      } else if (trailingIcon is Widget) {
        trailingWidget = trailingIcon as Widget;
      }
    }

    return KeyNestPressScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: KeyNestTokens.durationShort,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: bg,
          border: border,
          borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected && showCheckmark) ...[
              Icon(
                Icons.check_rounded,
                size: 14,
                color: textColor,
              ),
              const SizedBox(width: 5),
            ],
            if (iconWidget != null && (!isSelected || !showCheckmark || icon == Icons.keyboard_arrow_down_rounded)) ...[
              iconWidget,
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: textColor,
                fontSize: 12.5,
              ),
            ),
            if (trailingWidget != null) ...[
              const SizedBox(width: 5),
              trailingWidget,
            ],
          ],
        ),
      ),
    );
  }
}
