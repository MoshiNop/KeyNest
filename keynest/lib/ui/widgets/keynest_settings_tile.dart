import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/platform.dart';

class KeyNestSettingsGroup extends StatelessWidget {
  const KeyNestSettingsGroup({
    super.key,
    this.header,
    this.headerIcon,
    this.subHeader,
    this.hue = KeyNestHue.indigo,
    required this.children,
    this.margin = const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  });

  final String? header;
  /// Kept for callers; headings are text only.
  final dynamic headerIcon;
  final String? subHeader;
  /// Color of the icons of the tiles in this group.
  final KeyNestHue hue;
  final List<Widget> children;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) KeyNestSectionLabel(header!),
          if (subHeader != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
              child: Text(
                subHeader!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
              ),
            ),
          _GroupHue(
            hue: hue,
            child: KeyNestFieldGroup(margin: EdgeInsets.zero, children: children),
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

class KeyNestSettingsTile extends StatelessWidget {
  const KeyNestSettingsTile({
    super.key,
    required this.title,
    this.titleWidget,
    this.subtitle,
    required this.icon,
    this.iconColor,
    this.iconBgColor,
    this.trailing,
    this.badge,
    this.onTap,
  });

  final String title;
  final Widget? titleWidget;
  final String? subtitle;
  final dynamic icon;
  final Color? iconColor;
  final Color? iconBgColor;
  final Widget? trailing;
  final String? badge;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final iconSize = isDesktop ? 18.0 : 21.0;
    final hue = _GroupHue.of(context);
    final effectiveColor = iconColor ?? hue.content(isDark);
    Widget iconWidget;
    if (icon is Widget) {
      iconWidget = icon as Widget;
    } else if (icon is FaIconData) {
      iconWidget = FaIcon(icon as FaIconData, size: iconSize, color: effectiveColor);
    } else if (icon is IconData) {
      iconWidget = Icon(icon as IconData, size: iconSize, color: effectiveColor);
    } else {
      iconWidget = const SizedBox();
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: isDesktop ? 10 : 14,
          ),
          child: Row(
            children: [
              Container(
                width: isDesktop ? 34 : 40,
                height: isDesktop ? 34 : 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color:
                      iconBgColor ??
                      iconColor?.withValues(alpha: 0.14) ??
                      hue.container(isDark),
                  borderRadius: BorderRadius.circular(isDesktop ? 11 : 13),
                ),
                child: iconWidget,
              ),
              const SizedBox(width: 14),
              // Title & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (titleWidget != null)
                      titleWidget!
                    else
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? KeyNestPalette.textPrimaryDark
                                    : KeyNestPalette.textPrimaryLight,
                              ),
                            ),
                          ),
                          if (badge != null) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: KeyNestPalette.warningColorFor(Theme.of(context).brightness == Brightness.dark),
                                borderRadius: BorderRadius.circular(KeyNestTokens.radiusPill),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    KeyNestSymbols.lock,
                                    size: 10,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    badge!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 1),
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? KeyNestPalette.textSecondaryDark
                              : KeyNestPalette.textSecondaryLight,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              // Trailing
              if (trailing != null) ...[
                const SizedBox(width: 12),
                trailing!,
              ] else if (onTap != null) ...[
                const SizedBox(width: 12),
                Icon(
                  KeyNestSymbols.chevronRight,
                  size: 18,
                  color: isDark
                      ? KeyNestPalette.textTertiaryDark
                      : KeyNestPalette.textTertiaryLight,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
