import 'package:flutter/material.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/shell_scope.dart';

class KeyNestEntryCountHeader extends StatelessWidget {
  const KeyNestEntryCountHeader({
    super.key,
    required this.count,
    this.singularLabel = 'entry',
    this.pluralLabel = 'entries',
    this.customText,
    this.padding = const EdgeInsets.fromLTRB(20, 6, 20, 8),
    this.trailing,
    this.followsGroup = false,
  });

  /// Whether there is another group of rows right above.
  final bool followsGroup;

  final int count;
  final String singularLabel;
  final String pluralLabel;
  final String? customText;
  final EdgeInsetsGeometry padding;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    if (trailing == null &&
        (KeyNestShellScope.maybeOf(context)?.toolbarShowsCount ?? false)) {
      return SizedBox(height: followsGroup ? 14 : 2);
    }
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final text =
        customText ?? '$count ${count == 1 ? singularLabel : pluralLabel}';

    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: theme.textTheme.labelLarge?.copyWith(
              color: isDark
                  ? KeyNestPalette.textSecondaryDark
                  : KeyNestPalette.textSecondaryLight,
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
