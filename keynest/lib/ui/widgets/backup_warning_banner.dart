import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';

class BackupBanner extends StatelessWidget {
  const BackupBanner(
    this.bannerText, {
    required this.backupWidget,
    required this.dismissText,
    this.onDismiss,
  });

  final String bannerText;

  final String dismissText;

  final Widget backupWidget;

  final Function? onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      padding: const EdgeInsets.fromLTRB(12, 10, 6, 4),
      decoration: BoxDecoration(
        color: isDark
            ? KeyNestTokens.darkSurfaceVariant
            : KeyNestTokens.lightBackground,
        borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            bannerText,
            style: theme.textTheme.bodySmall?.copyWith(
              color: KeyNestTokens.textPrimaryFor(isDark),
            ),
          ),
          OverflowBar(
            alignment: MainAxisAlignment.end,
            overflowAlignment: OverflowBarAlignment.end,
            children: [
              TextButton(
                onPressed: () => onDismiss?.call(),
                child: Text(dismissText),
              ),
              backupWidget,
            ],
          ),
        ],
      ),
    );
  }
}
