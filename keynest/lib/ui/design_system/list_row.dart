import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/ui/design_system/shapes.dart';
import 'package:keynest/utils/platform.dart';

/// A list row: icon, title, one line of detail.
///
/// Rows of a group sit close together; [segment] rounds the outer corners of
/// the group. The selected row turns into a fully rounded, tinted one.
class KeyNestListRow extends StatefulWidget {
  const KeyNestListRow({
    super.key,
    required this.title,
    this.leading,
    this.subtitle,
    this.trailing,
    this.hoverTrailing,
    this.trailingIsAction = false,
    this.isSelected = false,
    this.onTap,
    this.onLongPress,
    this.onSecondaryTapUp,
    this.minHeight,
    this.segment = KeyNestSegment.single,
  });

  final KeyNestSegment segment;
  final Widget? leading;
  final Widget title;
  final Widget? subtitle;

  /// Always visible.
  final Widget? trailing;

  /// Replaces [trailing] while the pointer is over the row.
  final Widget? hoverTrailing;

  /// [trailing] ends in an icon button. Its padding then counts as part of the
  /// inset, so that all trailing glyphs of a list end on one line.
  final bool trailingIsAction;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final GestureTapUpCallback? onSecondaryTapUp;
  final double? minHeight;

  @override
  State<KeyNestListRow> createState() => _KeyNestListRowState();
}

class _KeyNestListRowState extends State<KeyNestListRow> {
  bool _hovered = false;
  bool _focused = false;

  void _onFocusChange(bool value) {
    // Only for the keyboard: a click must not leave a ring behind.
    final focused =
        value &&
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional;
    if (focused != _focused) {
      setState(() => _focused = focused);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final radius = widget.isSelected
        ? BorderRadius.circular(KeyNestTokens.radiusCard)
        : widget.segment.radius();
    final textColor = widget.isSelected
        ? KeyNestTokens.onSelection(isDark)
        : KeyNestTokens.textPrimaryFor(isDark);
    final showsHover = _hovered && widget.hoverTrailing != null;
    final trailing = showsHover ? widget.hoverTrailing : widget.trailing;
    final inset = isDesktop ? 12.0 : 16.0;
    final endInset = showsHover || (trailing != null && widget.trailingIsAction)
        ? (isDesktop ? 6.0 : 3.0)
        : inset;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        isDesktop ? 12 : 16,
        0,
        isDesktop ? 12 : 16,
        KeyNestTokens.segmentGap,
      ),
      child: Material(
        color: widget.isSelected
            ? KeyNestTokens.selection(isDark)
            : KeyNestTokens.segment(isDark),
        // Material animates between shapes, which is what makes the corners
        // open up when a row is selected.
        animationDuration: KeyNestMotion.duration(
          context,
          KeyNestMotion.spatialFast,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: _focused
              ? BorderSide(
                  color: KeyNestTokens.primaryColorFor(isDark),
                  width: 2,
                )
              : BorderSide.none,
        ),
        child: InkWell(
          borderRadius: radius,
          focusColor: Colors.transparent,
          onFocusChange: _onFocusChange,
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          onSecondaryTapUp: widget.onSecondaryTapUp,
          onHover: widget.hoverTrailing == null
              ? null
              : (value) => setState(() => _hovered = value),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: widget.minHeight ?? (isDesktop ? 56 : 72),
            ),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                inset,
                isDesktop ? 8 : 12,
                endInset,
                isDesktop ? 8 : 12,
              ),
              child: Row(
                children: [
                  if (widget.leading != null) ...[
                    widget.leading!,
                    SizedBox(width: isDesktop ? 12 : 16),
                  ],
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DefaultTextStyle.merge(
                          style: theme.textTheme.titleMedium!.copyWith(
                            height: 1.3,
                            color: textColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          child: widget.title,
                        ),
                        if (widget.subtitle != null) ...[
                          SizedBox(height: isDesktop ? 1 : 2),
                          DefaultTextStyle.merge(
                            style: theme.textTheme.bodySmall!.copyWith(
                              height: 1.3,
                              color: widget.isSelected
                                  ? textColor.withValues(alpha: 0.8)
                                  : KeyNestTokens.textSecondaryFor(isDark),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            child: widget.subtitle!,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: 8),
                    trailing,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small square icon button for rows and toolbars.
class KeyNestRowAction extends StatelessWidget {
  const KeyNestRowAction({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.color,
    this.isActive = false,
    this.size,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? color;
  final bool isActive;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final extent = size ?? (isDesktop ? 32.0 : KeyNestTokens.minTouchTarget);
    final foreground =
        color ??
        (isActive
            ? KeyNestTokens.primaryColorFor(isDark)
            : KeyNestTokens.textSecondaryFor(isDark));
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: isDesktop ? 20 : 22),
      style: IconButton.styleFrom(
        foregroundColor: foreground,
        disabledForegroundColor: foreground.withValues(alpha: 0.35),
        backgroundColor: isActive ? KeyNestTokens.selection(isDark) : null,
        fixedSize: Size.square(extent),
        minimumSize: Size.square(extent),
        padding: EdgeInsets.zero,
        visualDensity: VisualDensity.standard,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}

/// Tile that every list icon sits in: a glyph for typed items, a monogram for
/// logins without a website icon. Typed items use the color of their type,
/// monograms a color derived from the name.
class KeyNestItemAvatar extends StatelessWidget {
  const KeyNestItemAvatar({
    super.key,
    this.icon,
    this.monogram,
    this.child,
    this.size,
    this.isImage = false,
    this.hue,
    this.shape,
  });

  final IconData? icon;
  final String? monogram;
  final Widget? child;
  final double? size;

  /// Website icons are drawn for a white page, so they keep one in dark mode.
  final bool isImage;
  final KeyNestHue? hue;

  /// Rounded square if not set.
  final KeyNestShape? shape;

  static double get defaultSize => KeyNestPlatform.isDesktopOrWeb ? 36 : 44;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final extent = size ?? defaultSize;
    final letter = monogram?.trim();
    final colors =
        hue ??
        (letter == null ? KeyNestHue.neutral : KeyNestHue.forName(letter));
    final foreground = colors.content(isDark);
    return Container(
      width: extent,
      height: extent,
      alignment: Alignment.center,
      decoration: shape != null
          ? ShapeDecoration(
              color: colors.container(isDark),
              shape: KeyNestShapeBorder(shape!),
            )
          : BoxDecoration(
              color: isImage ? Colors.white : colors.container(isDark),
              borderRadius: BorderRadius.circular(extent * 0.32),
              border: isImage && !isDark
                  ? Border.all(color: KeyNestTokens.hairline(isDark))
                  : null,
            ),
      child:
          child ??
          (icon != null
              ? Icon(icon, size: extent * 0.5, color: foreground)
              : Text(
                  letter == null || letter.isEmpty
                      ? '?'
                      : letter.characters.first.toUpperCase(),
                  textScaler: TextScaler.noScaling,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: extent * 0.44,
                    fontWeight: FontWeight.w600,
                    height: 1,
                    letterSpacing: 0,
                    color: foreground,
                  ),
                )),
    );
  }
}

/// Short message centered in an otherwise empty list.
class KeyNestListMessage extends StatelessWidget {
  const KeyNestListMessage(this.text, {super.key, this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
            if (action != null) ...[const SizedBox(height: 16), action!],
          ],
        ),
      ),
    );
  }
}
