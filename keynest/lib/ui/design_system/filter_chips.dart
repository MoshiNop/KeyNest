import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/platform.dart';

/// Filter chip for selection and filtering sheets.
class KeyNestFilterChip extends StatelessWidget {
  const KeyNestFilterChip({
    super.key,
    required this.selected,
    required this.onClick,
    required this.label,
    this.selectedIcon = KeyNestSymbols.check,
    this.leadingIcon,
  });

  final bool selected;
  final VoidCallback onClick;
  final String label;
  final IconData selectedIcon;
  final Widget? leadingIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final containerColor = selected
        ? KeyNestTokens.selection(isDark)
        : (isDark
              ? KeyNestTokens.darkSurfaceVariant
              : KeyNestTokens.lightSurfaceVariant);
    final contentColor = selected
        ? KeyNestTokens.onSelection(isDark)
        : KeyNestTokens.textPrimaryFor(isDark);

    return KeyNestPressScale(
      onTap: onClick,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: KeyNestPlatform.isDesktopOrWeb
              ? 40
              : KeyNestTokens.minTouchTarget,
        ),
        child: Center(
          widthFactor: 1.0,
          child: AnimatedContainer(
            duration: KeyNestMotion.duration(
              context,
              KeyNestMotion.spatialFast,
            ),
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(minHeight: 32),
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              color: containerColor,
              borderRadius: BorderRadius.circular(selected ? 20 : 12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  Icon(selectedIcon, size: 18.0, color: contentColor),
                  const SizedBox(width: 6.0),
                ] else if (leadingIcon != null) ...[
                  IconTheme(
                    data: IconThemeData(size: 18.0, color: contentColor),
                    child: leadingIcon!,
                  ),
                  const SizedBox(width: 6.0),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: contentColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Inline status marker badge with semantic coloring.
class KeyNestStatusBadge extends StatelessWidget {
  const KeyNestStatusBadge({
    super.key,
    String? text,
    String? label,
    this.icon,
    this.tone = KeyNestSemanticTone.neutral,
    this.onClick,
    this.containerColor,
    this.contentColor,
    this.padding,
    this.textStyle,
  }) : text = text ?? label;

  const KeyNestStatusBadge.compact({
    super.key,
    String? text,
    String? label,
    this.icon,
    this.tone = KeyNestSemanticTone.neutral,
    this.onClick,
    this.containerColor,
    this.contentColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
    this.textStyle = const TextStyle(fontSize: 11, height: 1.3),
  }) : text = text ?? label;

  final String? text;
  final IconData? icon;
  final KeyNestSemanticTone tone;
  final VoidCallback? onClick;
  final Color? containerColor;
  final Color? contentColor;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = containerColor ?? tone.container(context);
    final fg = contentColor ?? tone.content(context);

    final resolvedPadding =
        padding ?? const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0);
    final resolvedTextStyle =
        (textStyle == null
                ? theme.textTheme.labelMedium
                : theme.textTheme.labelSmall?.merge(textStyle))
            ?.copyWith(
          color: fg,
          fontWeight: textStyle?.fontWeight ?? FontWeight.w500,
        );

    Widget badge = AnimatedContainer(
      duration: KeyNestTokens.durationShort,
      padding: resolvedPadding,
      decoration: ShapeDecoration(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: (resolvedTextStyle?.fontSize != null)
                  ? (resolvedTextStyle!.fontSize! + 3.0)
                  : 14.0,
              color: fg,
            ),
            if (text != null) const SizedBox(width: 4.0),
          ],
          if (text != null)
            Text(
              text!,
              style: resolvedTextStyle,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );

    if (onClick != null) {
      badge = KeyNestPressScale(
        onTap: onClick,
        child: badge,
      );
    }

    return badge;
  }
}
