import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';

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
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 6),
      decoration: BoxDecoration(
        color: KeyNestHue.amber.container(isDark),
        borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.cloud_off_rounded,
                size: 20,
                color: KeyNestHue.amber.content(isDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  bannerText,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: KeyNestHue.amber.content(isDark),
                  ),
                ),
              ),
            ],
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
