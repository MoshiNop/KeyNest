import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';

/// Hint, warning or error that stays in the page. The tone only colors the
/// sign, so that the text stays easy to read.
class KeyNestNotice extends StatelessWidget {
  const KeyNestNotice({
    super.key,
    required this.message,
    this.title,
    this.icon,
    this.tone = KeyNestSemanticTone.neutral,
    this.trailing,
    this.isInset = false,
  });

  final String message;
  final String? title;

  /// By default the sign that belongs to [tone].
  final IconData? icon;
  final KeyNestSemanticTone tone;
  final Widget? trailing;

  /// For notices inside of a dialog or a group, whose surface is lighter than
  /// a page.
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
          Icon(
            icon ??
                switch (tone) {
                  KeyNestSemanticTone.warning => KeyNestSymbols.warning,
                  KeyNestSemanticTone.error => KeyNestSymbols.error,
                  KeyNestSemanticTone.success => KeyNestSymbols.checkCircle,
                  _ => KeyNestSymbols.info,
                },
            size: 20,
            color: tone.accent(context),
          ),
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
          if (trailing != null) ...[const SizedBox(width: 12), trailing!],
        ],
      ),
    );
    return isInset
        ? KeyNestInsetPanel(children: [content])
        : KeyNestFieldGroup(margin: EdgeInsets.zero, children: [content]);
  }
}
