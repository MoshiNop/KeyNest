import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/loc.dart';

/// Title of a sheet, below the handle that shows it can be dragged away. A
/// dialog has a close button instead.
class KeyNestSheetHeader extends StatelessWidget {
  const KeyNestSheetHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.isDialog = false,
    this.onClose,
  });

  final String title;
  final String? subtitle;
  final bool isDialog;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isDialog)
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 32,
            height: 4,
            decoration: ShapeDecoration(
              color: KeyNestTokens.textTertiaryFor(
                isDark,
              ).withValues(alpha: 0.4),
              shape: const StadiumBorder(),
            ),
          ),
        Padding(
          padding: EdgeInsets.fromLTRB(24, isDialog ? 20 : 16, 12, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: KeyNestTokens.textPrimaryFor(isDark),
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onClose != null)
                IconButton(
                  tooltip: context.loc.close,
                  icon: const Icon(KeyNestSymbols.close, size: 22),
                  onPressed: onClose,
                )
              else
                const SizedBox(width: 12),
            ],
          ),
        ),
      ],
    );
  }
}

/// Surface of a sheet of choices: header, choices that scroll, and optionally
/// a button that stays in view below them.
class KeyNestSheetFrame extends StatelessWidget {
  const KeyNestSheetFrame({
    super.key,
    required this.title,
    this.subtitle,
    this.isDialog = false,
    this.footer,
    required this.children,
  });

  final String title;
  final String? subtitle;

  /// Shown in the middle of the window, where another widget clips it.
  final bool isDialog;
  final Widget? footer;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final footer = this.footer;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: isDialog
          ? null
          : const BorderRadius.vertical(
              top: Radius.circular(KeyNestTokens.radiusSheet),
            ),
      clipBehavior: isDialog ? Clip.none : Clip.antiAlias,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              KeyNestSheetHeader(
                title: title,
                subtitle: subtitle,
                isDialog: isDialog,
                onClose: isDialog ? () => Navigator.of(context).pop() : null,
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: EdgeInsets.fromLTRB(
                    12,
                    0,
                    12,
                    footer == null ? 16 : 8,
                  ),
                  children: children,
                ),
              ),
              if (footer != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
                  child: footer,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One choice of a sheet.
class KeyNestChoiceRow extends StatelessWidget {
  const KeyNestChoiceRow({
    super.key,
    required this.title,
    this.leading,
    this.subtitle,
    this.isSelected = false,
    this.color,
    required this.onTap,
  });

  final Widget? leading;
  final String title;
  final String? subtitle;
  final bool isSelected;

  /// Of the title. By its state if not set.
  final Color? color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(KeyNestTokens.radiusCompact);
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected
            ? KeyNestTokens.selection(isDark)
            : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              child: Row(
                children: [
                  if (leading != null) ...[leading!, const SizedBox(width: 14)],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color:
                                color ??
                                (isSelected
                                    ? KeyNestTokens.onSelection(isDark)
                                    : KeyNestTokens.textPrimaryFor(isDark)),
                          ),
                        ),
                        if (subtitle != null)
                          Text(
                            subtitle!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: KeyNestTokens.textSecondaryFor(isDark),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (isSelected) ...[
                    const SizedBox(width: 12),
                    Icon(
                      KeyNestSymbols.check,
                      size: 20,
                      color: KeyNestTokens.onSelection(isDark),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
