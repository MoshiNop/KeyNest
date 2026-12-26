import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/loc.dart';

/// Heading of a dialog or sheet: what it is about, in a sign and two lines.
class KeyNestDialogHeader extends StatelessWidget {
  const KeyNestDialogHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.shape = KeyNestShape.gem,
    this.onClose,
  });

  final IconData icon;
  final KeyNestShape shape;
  final String title;
  final String subtitle;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        KeyNestShapeIcon(icon: icon, shape: shape, size: 52),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 2),
              Text(title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(
                    theme.brightness == Brightness.dark,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (onClose != null) ...[
          const SizedBox(width: 8),
          IconButton(
            tooltip: context.loc.close,
            icon: const Icon(KeyNestSymbols.close, size: 20),
            onPressed: onClose,
          ),
        ],
      ],
    );
  }
}

/// Selectable row of a form: a round mark, a title and a line of detail.
class KeyNestRadioRow extends StatelessWidget {
  const KeyNestRadioRow({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: KeyNestTokens.minTouchTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 20,
                    color: isSelected ? theme.colorScheme.primary : secondary,
                  ),
                  const SizedBox(width: 14),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleSmall),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: secondary,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(
                  isSelected
                      ? KeyNestSymbols.radioButtonChecked
                      : KeyNestSymbols.radioButtonUnchecked,
                  size: 20,
                  color: isSelected
                      ? theme.colorScheme.primary
                      : KeyNestTokens.textTertiaryFor(isDark),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Row of a form that is turned on or off with a switch.
class KeyNestSwitchRow extends StatelessWidget {
  const KeyNestSwitchRow({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(
      theme.brightness == Brightness.dark,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20, color: secondary),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondary,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch.adaptive(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/// Outcome of an action. The bar keeps its usual color; the sign in front
/// tells success from failure.
SnackBar keyNestStatusSnackBar(
  String text, {
  bool isError = false,
  Duration duration = const Duration(milliseconds: 1800),
}) => SnackBar(
  duration: duration,
  content: Row(
    children: [
      // The bar is dark in both modes, so these are the tones for dark.
      Icon(
        isError ? KeyNestSymbols.error : KeyNestSymbols.checkCircle,
        size: 20,
        color: isError ? KeyNestTokens.darkError : KeyNestTokens.darkSuccess,
      ),
      const SizedBox(width: 12),
      Expanded(child: Text(text)),
    ],
  ),
);
