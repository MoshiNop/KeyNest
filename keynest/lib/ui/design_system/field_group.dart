import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/list_row.dart';
import 'package:keynest/utils/platform.dart';

/// One surface holding related fields, separated by hairlines.
class KeyNestFieldGroup extends StatelessWidget {
  const KeyNestFieldGroup({
    super.key,
    required this.children,
    this.title,
    this.trailing,
    this.margin = const EdgeInsets.only(bottom: 16),
  });

  final List<Widget> children;
  final String? title;
  final Widget? trailing;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hairline = KeyNestTokens.hairline(isDark);
    return Padding(
      padding: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) KeyNestSectionLabel(title!, trailing: trailing),
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
              border: Border.all(color: hairline),
            ),
            child: Material(
              color: isDark
                  ? KeyNestTokens.darkSurface
                  : KeyNestTokens.lightSurface,
              borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0)
                      Divider(height: 1, thickness: 1, color: hairline),
                    children[i],
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Text input that sits inside a [KeyNestFieldRow] without a box of its own.
InputDecoration keyNestInlineInput(String hint) => InputDecoration(
  hintText: hint,
  isDense: true,
  filled: false,
  border: InputBorder.none,
  enabledBorder: InputBorder.none,
  focusedBorder: InputBorder.none,
  errorBorder: InputBorder.none,
  focusedErrorBorder: InputBorder.none,
  contentPadding: EdgeInsets.zero,
);

class KeyNestSectionLabel extends StatelessWidget {
  const KeyNestSectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 4, 2, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.titleSmall?.copyWith(
                color: KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Label above value. The whole row is the copy target; the copy affordance
/// shows on hover so resting state stays clean.
class KeyNestFieldRow extends StatefulWidget {
  const KeyNestFieldRow({
    super.key,
    this.label,
    required this.value,
    this.actions = const [],
    this.onTap,
    this.showCopyHint = true,
  });

  /// Omitted when the group title already names the field.
  final String? label;
  final Widget value;
  final List<Widget> actions;
  final VoidCallback? onTap;
  final bool showCopyHint;

  @override
  State<KeyNestFieldRow> createState() => _KeyNestFieldRowState();
}

class _KeyNestFieldRowState extends State<KeyNestFieldRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final canCopy = widget.onTap != null && widget.showCopyHint;

    return InkWell(
      onTap: widget.onTap,
      onHover: canCopy ? (value) => setState(() => _hovered = value) : null,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: isDesktop ? 54 : 64),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, isDesktop ? 8 : 11, 8, isDesktop ? 9 : 11),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.label != null) ...[
                      Text(
                        widget.label!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    DefaultTextStyle.merge(
                      style: theme.textTheme.bodyLarge!.copyWith(
                        color: KeyNestTokens.textPrimaryFor(isDark),
                      ),
                      child: widget.value,
                    ),
                  ],
                ),
              ),
              if (canCopy)
                Visibility.maintain(
                  visible: _hovered || !isDesktop,
                  child: KeyNestRowAction(
                    icon: Icons.content_copy_rounded,
                    tooltip: 'Copy',
                    onPressed: widget.onTap,
                  ),
                ),
              ...widget.actions,
            ],
          ),
        ),
      ),
    );
  }
}

/// Renders a revealed secret with digits and symbols in distinct colors, so
/// that look-alikes such as O/0 and l/1 can be told apart.
class KeyNestSecretText extends StatelessWidget {
  const KeyNestSecretText(this.value, {super.key, this.maxLines = 4});

  final String value;
  final int? maxLines;

  static const _fontFamily = 'JetBrainsMono';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final digit = isDark ? const Color(0xFF8FB4FF) : const Color(0xFF1D4FD1);
    final symbol = isDark ? const Color(0xFFFFA28A) : const Color(0xFFB4431F);
    final spans = <TextSpan>[];
    final buffer = StringBuffer();
    Color? current;
    void flush() {
      if (buffer.isNotEmpty) {
        spans.add(
          TextSpan(
            text: buffer.toString(),
            style: current == null ? null : TextStyle(color: current),
          ),
        );
        buffer.clear();
      }
    }

    for (final rune in value.runes) {
      final isDigit = rune >= 0x30 && rune <= 0x39;
      final isAsciiSymbol =
          rune > 0x20 &&
          rune < 0x7F &&
          !isDigit &&
          !(rune >= 0x41 && rune <= 0x5A) &&
          !(rune >= 0x61 && rune <= 0x7A);
      final color = isDigit ? digit : (isAsciiSymbol ? symbol : null);
      if (color != current) {
        flush();
        current = color;
      }
      buffer.writeCharCode(rune);
    }
    flush();
    return Text.rich(
      TextSpan(children: spans),
      semanticsLabel: value,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      style: const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        letterSpacing: 0.2,
      ),
    );
  }
}
