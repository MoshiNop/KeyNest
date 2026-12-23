import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/field_group.dart';
import 'package:keynest/utils/platform.dart';

class KeyNestSettingsGroup extends StatelessWidget {
  const KeyNestSettingsGroup({
    super.key,
    this.header,
    this.headerIcon,
    this.subHeader,
    required this.children,
    this.margin = const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  });

  final String? header;
  /// Kept for callers; headings are text only.
  final dynamic headerIcon;
  final String? subHeader;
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
          KeyNestFieldGroup(margin: EdgeInsets.zero, children: children),
        ],
      ),
    );
  }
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
    final effectiveColor = iconColor ?? KeyNestTokens.textSecondaryFor(isDark);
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
              SizedBox(
                width: 24,
                height: 24,
                child: Center(
                  child: iconWidget,
                ),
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
                                color: KeyNestPalette.warning,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.lock_rounded,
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
                  Icons.chevron_right_rounded,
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
