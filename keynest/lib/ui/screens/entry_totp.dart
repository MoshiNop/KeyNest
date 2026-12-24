import 'package:flutter/material.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';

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

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            verticalDirection: VerticalDirection.up,
            children: [
              Text(
                otpCode.isNotEmpty ? otpCode : '------',
                maxLines: 1,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontFamily: KeyNestTheme.monoFontFamily,
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.25,
                  letterSpacing: 1.6,
                  color: KeyNestTokens.textPrimaryFor(isDark),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                loc.otpEntryLabel,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
              ),
            ],
          ),
        ),
        KeyNestCountdown(remaining: remaining, period: period),
      ],
    );
  }
}
