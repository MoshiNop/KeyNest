import 'package:flutter/material.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';

class OtpFieldEntryEditor extends StatelessWidget {
  const OtpFieldEntryEditor({
    super.key,
    required this.otpCode,
    required this.elapsed,
    required this.period,
  });

  final String otpCode;
  final int elapsed;
  final int period;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    final remaining = period - (elapsed % period);

    final urgent = remaining <= 5;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            verticalDirection: VerticalDirection.up,
            children: [
              Text(
                otpCode.isNotEmpty ? otpCode : '------',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFamily: KeyNestTheme.monoFontFamily,
                  letterSpacing: 1.5,
                  color: KeyNestTokens.textPrimaryFor(isDark),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                loc.otpEntryLabel,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
              ),
            ],
          ),
        ),
        Text(
          '${remaining}s',
          style: theme.textTheme.bodySmall?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
            color: urgent
                ? KeyNestPalette.errorColorFor(isDark)
                : KeyNestTokens.textSecondaryFor(isDark),
          ),
        ),
      ],
    );
  }
}
