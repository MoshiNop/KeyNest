import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/utils/platform.dart';

/// A flat list row: icon, title, one line of detail.
///
/// Rows carry no border or shadow of their own. State is shown by fill only
/// (hover, selected), which keeps long lists quiet and cheap to paint.
class KeyNestListRow extends StatefulWidget {
  const KeyNestListRow({
    super.key,
    required this.title,
    this.leading,
    this.subtitle,
    this.trailing,
    this.hoverTrailing,
    this.isSelected = false,
    this.onTap,
    this.onLongPress,
    this.onSecondaryTapUp,
    this.minHeight,
  });

  final Widget? leading;
  final Widget title;
  final Widget? subtitle;

  /// Always visible.
  final Widget? trailing;

  /// Replaces [trailing] while the pointer is over the row.
  final Widget? hoverTrailing;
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final radius = BorderRadius.circular(KeyNestTokens.radiusCompact);
    final trailing = _hovered && widget.hoverTrailing != null
        ? widget.hoverTrailing
        : widget.trailing;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: isDesktop ? 1 : 0),
      child: Material(
        color: widget.isSelected
            ? KeyNestTokens.selection(isDark)
            : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          onSecondaryTapUp: widget.onSecondaryTapUp,
          onHover: widget.hoverTrailing == null
              ? null
              : (value) => setState(() => _hovered = value),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: widget.minHeight ?? (isDesktop ? 50 : 64),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 10 : 12,
                vertical: isDesktop ? 6 : 10,
              ),
              child: Row(
                children: [
                  if (widget.leading != null) ...[
                    widget.leading!,
                    SizedBox(width: isDesktop ? 11 : 14),
                  ],
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DefaultTextStyle.merge(
                          style: theme.textTheme.titleMedium!.copyWith(
                            fontSize: isDesktop ? 13.5 : 15.5,
                            fontWeight: FontWeight.w500,
                            height: 1.3,
                            color: KeyNestTokens.textPrimaryFor(isDark),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          child: widget.title,
                        ),
                        if (widget.subtitle != null) ...[
                          SizedBox(height: isDesktop ? 1 : 2),
                          DefaultTextStyle.merge(
                            style: theme.textTheme.bodySmall!.copyWith(
                              fontSize: isDesktop ? 12 : 13.5,
                              height: 1.3,
                              color: KeyNestTokens.textSecondaryFor(isDark),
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
    final extent = size ?? (isDesktop ? 30.0 : 40.0);
    final foreground =
        color ??
        (isActive
            ? KeyNestTokens.primaryColorFor(isDark)
            : KeyNestTokens.textSecondaryFor(isDark));
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: isDesktop ? 17 : 21),
      style: IconButton.styleFrom(
        foregroundColor: foreground,
        disabledForegroundColor: foreground.withValues(alpha: 0.35),
        backgroundColor: isActive ? KeyNestTokens.selection(isDark) : null,
        fixedSize: Size.square(extent),
        minimumSize: Size.square(extent),
        padding: EdgeInsets.zero,
        visualDensity: VisualDensity.standard,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}

/// Square tile that every list icon sits in: a glyph for typed items, a
/// monogram for logins without a website icon.
class KeyNestItemAvatar extends StatelessWidget {
  const KeyNestItemAvatar({
    super.key,
    this.icon,
    this.monogram,
    this.child,
    this.size,
    this.isImage = false,
  });

  final IconData? icon;
  final String? monogram;
  final Widget? child;
  final double? size;

  /// Website icons are drawn for a white page, so they keep one in dark mode.
  final bool isImage;

  static double get defaultSize => KeyNestPlatform.isDesktopOrWeb ? 32 : 40;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final extent = size ?? defaultSize;
    final foreground = KeyNestTokens.textSecondaryFor(isDark);
    final letter = monogram?.trim();
    return Container(
      width: extent,
      height: extent,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isImage
            ? Colors.white
            : (isDark
                  ? KeyNestTokens.darkSurfaceVariant
                  : const Color(0xFFEDEFF4)),
        borderRadius: BorderRadius.circular(extent * 0.24),
        border: isImage && !isDark
            ? Border.all(color: KeyNestTokens.hairline(isDark))
            : null,
      ),
      child:
          child ??
          (icon != null
              ? Icon(icon, size: extent * 0.56, color: foreground)
              : Text(
                  letter == null || letter.isEmpty
                      ? '?'
                      : letter.characters.first.toUpperCase(),
                  textScaler: TextScaler.noScaling,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: extent * 0.44,
                    height: 1,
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
            if (action != null) ...[const SizedBox(height: 14), action!],
          ],
        ),
      ),
    );
  }
}
