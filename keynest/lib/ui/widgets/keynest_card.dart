import 'package:flutter/material.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';

/// Flat surface with a hairline border. Selection is shown by fill and border
/// color.
class KeyNestCard extends StatelessWidget {
  const KeyNestCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(KeyNestTokens.contentPadding),
    this.margin,
    this.borderRadius,
    this.border,
    this.backgroundColor,
    this.onTap,
    this.onLongPress,
    this.accentColor,
    this.isSelected = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final BoxBorder? border;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color? accentColor;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final r = borderRadius ?? BorderRadius.circular(KeyNestShapes.radiusCard);

    final bg =
        backgroundColor ??
        (isDark
            ? (accentColor != null
                  ? Color.alphaBlend(
                      accentColor!.withValues(alpha: 0.12),
                      KeyNestTokens.darkSurface,
                    )
                  : KeyNestTokens.darkSurface)
            : (accentColor != null
                  ? Color.alphaBlend(
                      accentColor!.withValues(alpha: 0.08),
                      KeyNestTokens.lightSurface,
                    )
                  : KeyNestTokens.lightSurface));

    final selectedBorderColor = isDark
        ? KeyNestPalette.primaryDark
        : KeyNestPalette.primary;

    final effectiveBg = isSelected
        ? (isDark
            ? Color.alphaBlend(
                selectedBorderColor.withValues(alpha: 0.12),
                bg,
              )
            : Color.alphaBlend(
                selectedBorderColor.withValues(alpha: 0.08),
                bg,
              ))
        : bg;

    final effectiveBorderColor = accentColor != null
        ? accentColor!.withValues(alpha: KeyNestTokens.tintedBorderAlpha)
        : (isDark
              ? KeyNestPalette.entryBorderDark
              : KeyNestPalette.entryBorderLight);

    final effectiveBorder = border ??
        (isSelected
            ? Border.all(
                color: selectedBorderColor,
                width: KeyNestTokens.borderWidth,
              )
            : Border.all(
                color: effectiveBorderColor,
                width: KeyNestTokens.borderWidth,
              ));

    Widget content = Container(
      margin: margin,
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: r,
        border: effectiveBorder,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: r,
        child: InkWell(
          borderRadius: r,
          onTap: onTap,
          onLongPress: onLongPress,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );

    if (onTap != null || onLongPress != null) {
      content = KeyNestPressScale(
        onTap: onTap,
        onLongPress: onLongPress,
        animateOnly: true,
        child: content,
      );
    }

    return content;
  }
}
