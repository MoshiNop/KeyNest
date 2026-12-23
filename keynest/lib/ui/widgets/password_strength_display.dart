import 'package:flutter/material.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/extension_methods.dart';
import 'package:zxcvbn/zxcvbn.dart';

/// Five steps that fill up with the strength of a password, and in words what
/// makes it weak.
class PasswordStrengthDisplay extends StatelessWidget {
  const PasswordStrengthDisplay({super.key, this.strength});

  final Result? strength;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    final score = strength?.score;
    final feedback = strength?.feedback.warning.takeUnlessBlank();
    final steps = score == null ? 0 : score.toInt() + 1;
    final color = switch (steps) {
      <= 2 => KeyNestTokens.errorColorFor(isDark),
      3 => KeyNestTokens.warningColorFor(isDark),
      _ => KeyNestTokens.successColorFor(isDark),
    };
    final text = [
      if (score != null) loc.passwordScore(score.toInt()),
      ?feedback,
    ].join(' • ');

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (var i = 0; i < 5; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              Expanded(
                child: AnimatedContainer(
                  duration: KeyNestMotion.reduced(context)
                      ? Duration.zero
                      : Duration(milliseconds: 180 + 60 * i),
                  height: 4,
                  decoration: BoxDecoration(
                    color: i < steps
                        ? color
                        : KeyNestTokens.textTertiaryFor(
                            isDark,
                          ).withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ],
        ),
        if (text.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: theme.textTheme.bodySmall?.copyWith(
              color: KeyNestTokens.textSecondaryFor(isDark),
            ),
          ),
        ],
      ],
    );
  }
}
