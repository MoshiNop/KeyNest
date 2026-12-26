import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/shell_scope.dart';
import 'package:keynest/utils/loc.dart';

class KeyNestEntryCountHeader extends StatelessWidget {
  const KeyNestEntryCountHeader({
    super.key,
    required this.count,
    this.customText,
    this.padding = const EdgeInsets.fromLTRB(20, 4, 20, 8),
    this.trailing,
    this.followsGroup = false,
  });

  /// Whether there is another group of rows right above.
  final bool followsGroup;

  final int count;

  /// By default the number of entries.
  final String? customText;
  final EdgeInsetsGeometry padding;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    if (trailing == null &&
        (KeyNestShellScope.maybeOf(context)?.toolbarShowsCount ?? false)) {
      return SizedBox(height: followsGroup ? 16 : 0);
    }
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final text = customText ?? context.loc.entryCountEntries(count);

    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: theme.textTheme.labelLarge?.copyWith(
              color: KeyNestTokens.textSecondaryFor(isDark),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
