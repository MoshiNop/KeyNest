import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';

/// Tonal surface. Selection is shown by fill and border.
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
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final r = borderRadius ?? BorderRadius.circular(KeyNestTokens.radiusCard);

    final primary = theme.colorScheme.primary;
    final base = backgroundColor ?? KeyNestTokens.segment(isDark);
    final effectiveBg = isSelected
        ? Color.alphaBlend(
            primary.withValues(alpha: isDark ? 0.12 : 0.08),
            base,
          )
        : base;
    final effectiveBorder =
        border ??
        (isSelected
            ? Border.all(color: primary, width: KeyNestTokens.borderWidth)
            : null);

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
