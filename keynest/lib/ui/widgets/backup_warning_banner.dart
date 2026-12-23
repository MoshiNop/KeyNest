import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/platform.dart';

/// Notice above a list. It lies on the same surface as the rows; only the icon
/// carries the color of its [tone].
class KeyNestListNotice extends StatelessWidget {
  const KeyNestListNotice({
    super.key,
    required this.icon,
    required this.text,
    required this.actions,
    this.detail,
    this.tone = KeyNestSemanticTone.primary,
  });

  final IconData icon;
  final String text;
  final String? detail;
  final KeyNestSemanticTone tone;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final inset = isDesktop ? 12.0 : 16.0;
    return Container(
      margin: EdgeInsets.fromLTRB(inset, 0, inset, isDesktop ? 12 : 8),
      padding: EdgeInsets.fromLTRB(inset, 12, 8, 4),
      decoration: BoxDecoration(
        color: KeyNestTokens.segment(isDark),
        borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: tone.accent(context)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(text, style: theme.textTheme.bodyMedium),
                    if (detail != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        detail!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          OverflowBar(
            alignment: MainAxisAlignment.end,
            overflowAlignment: OverflowBarAlignment.end,
            children: actions,
          ),
        ],
      ),
    );
  }
}

/// Text button for the less important action of a [KeyNestListNotice].
class KeyNestNoticeDismissButton extends StatelessWidget {
  const KeyNestNoticeDismissButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => TextButton(
    style: TextButton.styleFrom(
      foregroundColor: KeyNestTokens.textSecondaryFor(
        Theme.of(context).brightness == Brightness.dark,
      ),
    ),
    onPressed: onPressed,
    child: Text(label),
  );
}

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
  Widget build(BuildContext context) => KeyNestListNotice(
    icon: KeyNestSymbols.cloudOff,
    tone: KeyNestSemanticTone.warning,
    text: bannerText,
    actions: [
      KeyNestNoticeDismissButton(
        label: dismissText,
        onPressed: () => onDismiss?.call(),
      ),
      backupWidget,
    ],
  );
}
