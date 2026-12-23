import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/platform.dart';

/// Distance of the content of a screen from its sides.
double get keyNestPageInset => KeyNestPlatform.isDesktopOrWeb ? 20 : 16;

/// Side of the square in which an icon button at the end of a row reacts.
double get keyNestRowActionSize => KeyNestPlatform.isDesktopOrWeb ? 34 : 48;

/// Look of the second most important button of a view.
ButtonStyle keyNestTonalButton(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return ButtonStyle(
    backgroundColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.disabled)
          ? null
          : KeyNestTokens.selection(isDark),
    ),
    foregroundColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.disabled)
          ? null
          : KeyNestTokens.onSelection(isDark),
    ),
  );
}

/// Look of a button that belongs to one row of a list. Smaller than the
/// buttons of a page; the area that reacts to touch stays 48 px high.
ButtonStyle keyNestRowButton(BuildContext context) =>
    keyNestTonalButton(context).copyWith(
      minimumSize: const WidgetStatePropertyAll(Size(0, 34)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 14),
      ),
      visualDensity: VisualDensity.standard,
      textStyle: WidgetStatePropertyAll(
        Theme.of(context).textTheme.labelMedium,
      ),
    );

/// Title above a group of rows. Quiet, so that a long page of groups does not
/// turn into a page of headings.
class KeyNestGroupTitle extends StatelessWidget {
  const KeyNestGroupTitle(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(4, 0, 0, trailing == null ? 8 : 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.titleSmall?.copyWith(
                color: KeyNestTokens.textSecondaryFor(
                  theme.brightness == Brightness.dark,
                ),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class KeyNestSettingsGroup extends StatelessWidget {
  const KeyNestSettingsGroup({
    super.key,
    this.header,
    this.headerIcon,
    this.subHeader,
    this.hue = KeyNestHue.indigo,
    required this.children,
    this.margin,
  });

  final String? header;

  /// Kept for callers; headings are text only.
  final dynamic headerIcon;
  final String? subHeader;

  /// Color of the icons of the tiles in this group.
  final KeyNestHue hue;
  final List<Widget> children;

  /// The usual inset of a page if not set.
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding:
          margin ??
          EdgeInsets.fromLTRB(keyNestPageInset, 0, keyNestPageInset, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) KeyNestGroupTitle(header!),
          if (subHeader != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
              child: Text(
                subHeader!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
              ),
            ),
          _GroupHue(
            hue: hue,
            child: KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupHue extends InheritedWidget {
  const _GroupHue({required this.hue, required super.child});

  final KeyNestHue hue;

  static KeyNestHue of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_GroupHue>()?.hue ??
      KeyNestHue.indigo;

  @override
  bool updateShouldNotify(_GroupHue oldWidget) => oldWidget.hue != hue;
}

/// Tinted square with an icon, in front of a row or a heading.
class KeyNestTileIcon extends StatelessWidget {
  const KeyNestTileIcon({
    super.key,
    required this.icon,
    this.hue,
    this.color,
    this.backgroundColor,
    this.isBusy = false,
  });

  /// An [IconData], a [FaIconData] or a widget.
  final dynamic icon;

  /// That of the group if not set.
  final KeyNestHue? hue;
  final Color? color;
  final Color? backgroundColor;

  /// Shows the turning loader in place of the icon.
  final bool isBusy;

  static double get size => KeyNestPlatform.isDesktopOrWeb ? 36 : 40;

  @override
  Widget build(BuildContext context) {
    if (isBusy) {
      return SizedBox.square(
        dimension: size,
        child: Center(child: KeyNestLoader(size: size - 6)),
      );
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = hue ?? _GroupHue.of(context);
    final foreground = color ?? colors.content(isDark);
    final icon = this.icon;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            color?.withValues(alpha: isDark ? 0.18 : 0.12) ??
            colors.container(isDark),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: switch (icon) {
        final Widget widget => IconTheme.merge(
          data: IconThemeData(size: 20, color: foreground),
          child: widget,
        ),
        final FaIconData data => FaIcon(
          data,
          size: size * 0.45,
          color: foreground,
        ),
        final IconData data => Icon(
          data,
          size: KeyNestPlatform.isDesktopOrWeb ? 20 : 22,
          color: foreground,
        ),
        _ => null,
      },
    );
  }
}

class KeyNestSettingsTile extends StatelessWidget {
  const KeyNestSettingsTile({
    super.key,
    required this.title,
    this.titleWidget,
    this.subtitle,
    this.subtitleWidget,
    required this.icon,
    this.iconColor,
    this.iconBgColor,
    this.trailing,
    this.action,
    this.actionWidth = 110,
    this.hasIconButtonAtEnd = false,
    this.isBusy = false,
    this.isDestructive = false,
    this.onTap,
  });

  final String title;
  final Widget? titleWidget;
  final String? subtitle;
  final Widget? subtitleWidget;
  final dynamic icon;
  final Color? iconColor;
  final Color? iconBgColor;
  final Widget? trailing;

  /// A button at the end of the row. Moves below the text where it would leave
  /// too little room for it.
  final Widget? action;

  /// Roughly how wide [action] is.
  final double actionWidth;

  /// Whether [action] or [trailing] ends with an icon button. Its icon is then
  /// in line with the marks of the other rows.
  final bool hasIconButtonAtEnd;

  /// Shows the turning loader in place of the icon.
  final bool isBusy;

  /// Colors the row as one that removes something.
  final bool isDestructive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: action == null
            ? _buildRow(context)
            : LayoutBuilder(
                builder: (context, constraints) => _buildRow(
                  context,
                  isActionBelow:
                      constraints.maxWidth <
                      MediaQuery.textScalerOf(context).scale(210 + actionWidth),
                ),
              ),
      ),
    );
  }

  Widget _buildRow(BuildContext context, {bool isActionBelow = false}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: isDesktop ? 56 : 64),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          isDesktop ? 14 : 16,
          isDesktop ? 9 : 12,
          hasIconButtonAtEnd ? (isDesktop ? 7 : 3) : (isDesktop ? 14 : 16),
          isDesktop ? 9 : 12,
        ),
        child: Row(
          crossAxisAlignment: isActionBelow
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            KeyNestTileIcon(
              icon: icon,
              color: isDestructive ? theme.colorScheme.error : iconColor,
              backgroundColor: iconBgColor,
              isBusy: isBusy,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  titleWidget ??
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: isDestructive ? theme.colorScheme.error : null,
                        ),
                      ),
                  if (subtitle != null || subtitleWidget != null) ...[
                    const SizedBox(height: 2),
                    subtitleWidget ??
                        Text(
                          subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: KeyNestTokens.textSecondaryFor(isDark),
                          ),
                        ),
                  ],
                  if (isActionBelow) ...[
                    const SizedBox(height: 6),
                    Align(alignment: Alignment.centerRight, child: action),
                  ],
                ],
              ),
            ),
            if (action != null) ...[
              if (!isActionBelow) ...[const SizedBox(width: 12), action!],
            ] else if (trailing != null) ...[
              const SizedBox(width: 12),
              trailing!,
            ] else if (onTap != null) ...[
              const SizedBox(width: 12),
              const KeyNestTileChevron(),
            ],
          ],
        ),
      ),
    );
  }
}

/// Row of a long list that is built lazily and still looks like one group.
class KeyNestListSegment extends StatelessWidget {
  const KeyNestListSegment({
    super.key,
    required this.index,
    required this.count,
    required this.child,
  });

  final int index;
  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: index == 0 ? 0 : KeyNestTokens.segmentGap),
    child: Material(
      color: KeyNestTokens.segment(
        Theme.of(context).brightness == Brightness.dark,
      ),
      borderRadius: KeyNestSegment.of(index, count).radius(),
      clipBehavior: Clip.antiAlias,
      child: child,
    ),
  );
}

/// Mark at the end of a row that leads to another page. [KeyNestSymbols
/// .unfoldMore] says that the row opens a choice instead.
class KeyNestTileChevron extends StatelessWidget {
  const KeyNestTileChevron({
    super.key,
    this.icon = KeyNestSymbols.chevronRight,
  });

  final IconData icon;

  @override
  Widget build(BuildContext context) => Icon(
    icon,
    size: 20,
    color: KeyNestTokens.textTertiaryFor(
      Theme.of(context).brightness == Brightness.dark,
    ),
  );
}

/// State of something in a few words: a small colored icon and a label.
class KeyNestStatusLine extends StatelessWidget {
  const KeyNestStatusLine(
    this.label, {
    super.key,
    this.icon,
    this.tone = KeyNestSemanticTone.neutral,
    this.isBusy = false,
  });

  final String label;
  final IconData? icon;
  final KeyNestSemanticTone tone;

  /// Shows the turning loader in place of the icon.
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final color = tone.accent(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isBusy) ...[
          const KeyNestLoader(size: 16),
          const SizedBox(width: 6),
        ] else if (icon != null) ...[
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
        ],
        Flexible(
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

/// A message within a page or dialog. Only the icon carries the color of the
/// [tone].
class KeyNestNotice extends StatelessWidget {
  const KeyNestNotice({
    super.key,
    required this.message,
    this.title,
    this.icon = KeyNestSymbols.info,
    this.tone = KeyNestSemanticTone.neutral,
    this.isInset = false,
  });

  final String message;
  final String? title;
  final IconData icon;
  final KeyNestSemanticTone tone;

  /// For notices inside of a dialog, whose surface is lighter than a page.
  final bool isInset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final content = Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 16, 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: tone.accent(context)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(title!, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 2),
                ],
                Text(
                  message,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: title == null
                        ? KeyNestTokens.textPrimaryFor(isDark)
                        : KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    return isInset
        ? KeyNestInsetPanel(children: [content])
        : KeyNestFieldGroup(margin: EdgeInsets.zero, children: [content]);
  }
}

/// Related settings or facts within a dialog: slightly darker than its
/// surface, with a line between the [children].
class KeyNestInsetPanel extends StatelessWidget {
  const KeyNestInsetPanel({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
    clipBehavior: Clip.antiAlias,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const Divider(height: 1),
          child,
        ],
      ],
    ),
  );
}

/// One line of a [KeyNestInsetPanel].
class KeyNestInsetFact extends StatelessWidget {
  const KeyNestInsetFact({
    super.key,
    required this.icon,
    required this.value,
    this.label,
    this.detail,
    this.trailing,
  });

  final IconData icon;
  final String value;

  /// Above the [value].
  final String? label;

  /// Below the [value].
  final String? detail;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(
      theme.brightness == Brightness.dark,
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(14, 10, trailing == null ? 14 : 6, 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (label != null)
                  Text(
                    label!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondary,
                    ),
                  ),
                Text(value, style: theme.textTheme.titleSmall),
                if (detail != null)
                  Text(
                    detail!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondary,
                    ),
                  ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Tells how something went, with a small colored icon.
SnackBar keyNestStatusSnackBar(
  String message, {
  bool isError = false,
  Duration? duration,
}) => SnackBar(
  duration: duration ?? const Duration(seconds: 4),
  content: Row(
    children: [
      Icon(
        isError ? KeyNestSymbols.error : KeyNestSymbols.checkCircleFilled,
        size: 20,
        color: isError ? KeyNestTokens.darkError : KeyNestTokens.darkSuccess,
      ),
      const SizedBox(width: 12),
      Expanded(child: Text(message)),
    ],
  ),
);

/// Heading of a sheet, popover or custom dialog.
class KeyNestPanelHeader extends StatelessWidget {
  const KeyNestPanelHeader({
    super.key,
    required this.title,
    required this.icon,
    this.message,
    this.hue = KeyNestHue.indigo,
    this.iconColor,
    this.onClose,
    this.canClose = true,
  });

  final String title;
  final dynamic icon;
  final String? message;
  final KeyNestHue hue;
  final Color? iconColor;

  /// Pops the route if not set.
  final VoidCallback? onClose;

  /// False disables the close button for as long as something is running.
  final bool canClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        KeyNestTileIcon(icon: icon, hue: hue, color: iconColor),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleLarge),
              if (message != null) ...[
                const SizedBox(height: 2),
                Text(
                  message!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: KeyNestTokens.textSecondaryFor(
                      theme.brightness == Brightness.dark,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          tooltip: 'Close',
          icon: const Icon(KeyNestSymbols.close, size: 20),
          onPressed: canClose
              ? onClose ?? () => Navigator.of(context).pop()
              : null,
        ),
      ],
    );
  }
}

/// One of a few values to choose from.
class KeyNestChoiceRow extends StatelessWidget {
  const KeyNestChoiceRow({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(KeyNestTokens.radiusCompact);
    final color = isSelected
        ? KeyNestTokens.onSelection(isDark)
        : KeyNestTokens.textPrimaryFor(isDark);
    return Semantics(
      selected: isSelected,
      child: Material(
        color: isSelected
            ? KeyNestTokens.selection(isDark)
            : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: KeyNestPlatform.isDesktopOrWeb ? 42 : 52,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: theme.textTheme.bodyLarge?.copyWith(color: color),
                    ),
                  ),
                  if (isSelected)
                    Icon(KeyNestSymbols.check, size: 20, color: color),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
