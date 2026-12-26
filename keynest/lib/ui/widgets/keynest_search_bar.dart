import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_chips.dart';
import 'package:keynest/utils/loc.dart';

class KeyNestSearchBar extends StatelessWidget {
  const KeyNestSearchBar({
    super.key,
    required this.controller,
    this.focusNode,
    this.hintText,
    this.onChanged,
    this.onClear,
    this.trailing,
    this.onSortPressed,
    this.onViewModeToggle,
    this.isGridView = false,
    this.padding = const EdgeInsets.fromLTRB(16, 4, 16, 8),
  });

  final TextEditingController controller;
  final FocusNode? focusNode;

  /// By default a text about the whole vault.
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final Widget? trailing;
  final VoidCallback? onSortPressed;
  final VoidCallback? onViewModeToggle;
  final bool isGridView;
  final EdgeInsetsGeometry padding;

  /// Space above and below the text of a field with a fixed [height]. Shrinks
  /// with larger system text, which would otherwise leave the middle.
  static double insetFor(
    BuildContext context, {
    required double height,
    required double lineHeight,
  }) => math.max(
    0,
    (height - MediaQuery.textScalerOf(context).scale(lineHeight)) / 2,
  );

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(KeyNestTokens.radiusPill),
      borderSide: BorderSide(color: color, width: 2),
    );
    final primary = theme.colorScheme.primary;

    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48,
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: onChanged,
                textAlignVertical: TextAlignVertical.center,
                style: theme.textTheme.bodyMedium,
                decoration: InputDecoration(
                  isDense: true,
                  filled: true,
                  fillColor: KeyNestTokens.segment(isDark),
                  hintText: hintText ?? loc.searchBarHint,
                  hintMaxLines: 1,
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    color: KeyNestTokens.textTertiaryFor(isDark),
                  ),
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(left: 16, right: 12),
                    child: Icon(KeyNestSymbols.search, size: 20),
                  ),
                  prefixIconConstraints: const BoxConstraints(minWidth: 48),
                  suffixIcon: controller.text.isNotEmpty
                      ? IconButton(
                          tooltip: loc.clear,
                          icon: const Icon(KeyNestSymbols.close, size: 20),
                          onPressed: () {
                            controller.clear();
                            onClear?.call();
                            onChanged?.call('');
                          },
                        )
                      : null,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: insetFor(context, height: 48, lineHeight: 20),
                  ),
                  border: border(Colors.transparent),
                  enabledBorder: border(Colors.transparent),
                  focusedBorder: border(primary),
                ),
              ),
            ),
          ),
          if (onSortPressed != null) ...[
            const SizedBox(width: 10),
            _ActionSquareButton(
              icon: KeyNestSymbols.sort,
              tooltip: loc.searchBarSortItems,
              onPressed: onSortPressed!,
            ),
          ],
          if (onViewModeToggle != null) ...[
            const SizedBox(width: 8),
            _ActionSquareButton(
              icon: isGridView
                  ? KeyNestSymbols.viewList
                  : KeyNestSymbols.gridView,
              tooltip: isGridView
                  ? loc.searchBarListView
                  : loc.searchBarGridView,
              onPressed: onViewModeToggle!,
            ),
          ],
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing!,
          ],
        ],
      ),
    );
  }
}

class _ActionSquareButton extends StatelessWidget {
  const _ActionSquareButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      style: IconButton.styleFrom(
        backgroundColor: KeyNestTokens.segment(isDark),
        fixedSize: const Size.square(48),
      ),
    );
  }
}

/// A compact search button that smoothly expands horizontally into a search
/// input field when clicked, causing adjacent chips to shift fluidly.
class KeyNestExpandableSearchChip extends StatelessWidget {
  const KeyNestExpandableSearchChip({
    super.key,
    required this.controller,
    required this.focusNode,
    this.isExpanded = false,
    this.hintText,
    this.onChanged,
    this.onExpand,
    this.onCollapse,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isExpanded;

  /// By default a text about the whole vault.
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onExpand;
  final VoidCallback? onCollapse;

  static const _expandedWidth = 248.0;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    final textStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.2);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
        KeyNestChip.radius(isSelected: isExpanded),
      ),
      side: isExpanded
          ? BorderSide(color: theme.colorScheme.primary, width: 1.5)
          : BorderSide.none,
    );

    return SizedBox(
      height: KeyNestTokens.minTouchTarget,
      child: Center(
        child: AnimatedContainer(
          duration: KeyNestMotion.duration(context, KeyNestMotion.spatial),
          curve: Curves.easeOutCubic,
          width: isExpanded ? _expandedWidth : 44,
          height: KeyNestChip.height,
          child: Material(
            color: KeyNestTokens.segment(isDark),
            shape: shape,
            clipBehavior: Clip.antiAlias,
            child: isExpanded
                // Laid out at its final width while the field still grows.
                ? OverflowBox(
                    key: const ValueKey('search_expanded'),
                    alignment: Alignment.centerLeft,
                    minWidth: _expandedWidth,
                    maxWidth: _expandedWidth,
                    child: Row(
                      children: [
                        const SizedBox(width: 12),
                        Icon(
                          KeyNestSymbols.search,
                          size: 20,
                          color: secondary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: controller,
                            focusNode: focusNode,
                            onChanged: onChanged,
                            textAlignVertical: TextAlignVertical.center,
                            style: textStyle,
                            decoration: InputDecoration(
                              isDense: true,
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: hintText ?? loc.searchBarHint,
                              hintMaxLines: 1,
                              hintStyle: textStyle?.copyWith(
                                color: KeyNestTokens.textTertiaryFor(isDark),
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () {
                            if (controller.text.isNotEmpty) {
                              controller.clear();
                              onChanged?.call('');
                            }
                            onCollapse?.call();
                          },
                          child: SizedBox(
                            width: 40,
                            height: double.infinity,
                            child: Icon(
                              KeyNestSymbols.close,
                              size: 18,
                              color: secondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Tooltip(
                    key: const ValueKey('search_collapsed'),
                    message: loc.searchHint,
                    child: InkWell(
                      onTap: onExpand,
                      child: Center(
                        child: Icon(
                          KeyNestSymbols.search,
                          size: 20,
                          color: secondary,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
